import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

/// 기본 전송 계층(URLSession). 리다이렉트는 따라가지 않습니다.
final class ApickURLSessionTransport: NSObject, URLSessionTaskDelegate {
    private lazy var session: URLSession = URLSession(configuration: .ephemeral, delegate: self, delegateQueue: nil)

    func urlSession(_ session: URLSession, task: URLSessionTask, willPerformHTTPRedirection response: HTTPURLResponse,
                    newRequest request: URLRequest, completionHandler: @escaping (URLRequest?) -> Void) {
        completionHandler(nil)
    }

    func send(_ request: ApickRequest) async throws -> ApickRawResponse {
        var urlRequest = URLRequest(url: request.url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: request.timeout)
        urlRequest.httpMethod = request.method
        urlRequest.httpBody = request.body
        for (name, value) in request.headers { urlRequest.setValue(value, forHTTPHeaderField: name) }
        return try await withCheckedThrowingContinuation { continuation in
            let task = session.dataTask(with: urlRequest) { data, response, error in
                if let error = error as NSError? {
                    let timedOut = error.code == NSURLErrorTimedOut
                    continuation.resume(throwing: ApickTransportError(error.localizedDescription, timedOut: timedOut))
                    return
                }
                guard let http = response as? HTTPURLResponse else {
                    continuation.resume(throwing: ApickTransportError("Invalid response"))
                    return
                }
                var headers: [String: String] = [:]
                for (key, value) in http.allHeaderFields {
                    if let k = key as? String, let v = value as? String { headers[k.lowercased()] = v }
                }
                continuation.resume(returning: ApickRawResponse(status: http.statusCode, headers: headers, body: data ?? Data()))
            }
            task.resume()
        }
    }
}

/// 에이픽 RESTful API 클라이언트. 인증키는 https://apick.app 에서 발급받습니다.
public final class ApickClient {
    public static let version = "1.0.1"
    public static let defaultBaseURL = "https://apick.app"

    private let apiKey: String
    private let baseURL: String
    private let timeout: TimeInterval?
    private let transport: ApickTransport

    /// - Parameters:
    ///   - apiKey: 인증키. 생략하면 환경변수 `APICK_API_KEY` 를 읽습니다.
    ///   - baseURL: HTTPS 주소.
    ///   - timeout: 초. 생략하면 서비스별 기본값을 씁니다.
    ///   - transport: 직접 만든 전송 계층(시험용 등).
    public init(apiKey: String? = nil, baseURL: String = ApickClient.defaultBaseURL, timeout: TimeInterval? = nil,
                transport: ApickTransport? = nil) throws {
        let key = (apiKey ?? ProcessInfo.processInfo.environment["APICK_API_KEY"] ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        guard !key.isEmpty else {
            throw ApickError("apiKey is required. Pass it to ApickClient(apiKey:) or set APICK_API_KEY.")
        }
        guard let components = URLComponents(string: baseURL), components.scheme == "https",
              let host = components.host, !host.isEmpty, components.user == nil, components.password == nil else {
            throw ApickError("baseURL must be an HTTPS URL without embedded credentials.")
        }
        if let timeout = timeout, timeout <= 0 {
            throw ApickError("timeout must be a positive number of seconds.")
        }
        self.apiKey = key
        var base = baseURL
        while base.hasSuffix("/") { base.removeLast() }
        self.baseURL = base
        self.timeout = timeout
        if let transport = transport {
            self.transport = transport
        } else {
            let shared = ApickURLSessionTransport()
            self.transport = { try await shared.send($0) }
        }
    }

    /// 서비스 이름(camelCase)으로 JSON 서비스를 호출합니다.
    public func callJSON(_ service: String, _ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickResponse {
        let outcome = try await perform(service, params, idempotencyKey: idempotencyKey)
        switch outcome {
        case .json(let response): return response
        case .binary: throw ApickError("This service returns a file. Use callBinary.", code: "APICK_INVALID_RESPONSE")
        }
    }

    /// 서비스 이름(camelCase)으로 파일을 돌려주는 서비스를 호출합니다.
    public func callBinary(_ service: String, _ params: [String: Any] = [:], idempotencyKey: String? = nil) async throws -> ApickBinary {
        let outcome = try await perform(service, params, idempotencyKey: idempotencyKey)
        switch outcome {
        case .binary(let result): return result
        case .json: throw ApickError("This service returns JSON. Use callJSON.", code: "APICK_INVALID_RESPONSE")
        }
    }

    private enum Outcome {
        case json(ApickResponse)
        case binary(ApickBinary)
    }

    private func perform(_ service: String, _ params: [String: Any], idempotencyKey: String?) async throws -> Outcome {
        guard let definition = ApickService.table[service] else {
            throw ApickError("Unknown APICK service: \(service)")
        }
        let isBinary = definition.output == .binary
        var urlText = baseURL + definition.endpoint
        var headers = [
            "Accept": isBinary ? "*/*" : "application/json",
            "Authorization": "Bearer \(apiKey)",
            "User-Agent": "apick-swift/\(ApickClient.version)"
        ]
        if let key = idempotencyKey {
            guard !key.isEmpty, key.count <= 128 else {
                throw ApickError("idempotencyKey must be 1 to 128 characters.")
            }
            headers["X-Idempotency-Key"] = key
        }

        var body: Data?
        if definition.method == "GET" {
            let query = try ApickForm.query(params)
            if !query.isEmpty { urlText += "?" + query }
        } else if definition.json {
            headers["Content-Type"] = "application/json"
            guard JSONSerialization.isValidJSONObject(params) else {
                throw ApickError("params must contain only JSON-compatible values.")
            }
            body = try JSONSerialization.data(withJSONObject: params)
        } else {
            let (contentType, data) = try ApickForm.multipart(params, endpoint: definition.endpoint)
            headers["Content-Type"] = contentType
            body = data
        }
        guard let url = URL(string: urlText) else { throw ApickError("Invalid request URL.") }

        let seconds = timeout ?? Double(definition.timeoutMs) / 1000.0
        let raw: ApickRawResponse
        do {
            raw = try await transport(ApickRequest(method: definition.method, url: url, headers: headers, body: body, timeout: seconds))
        } catch let error as ApickTransportError {
            if error.timedOut {
                throw ApickError("APICK request timed out after \(Int((seconds * 1000).rounded())) ms.", code: "APICK_TIMEOUT")
            }
            throw ApickError(redact(error.message.isEmpty ? "APICK network request failed." : error.message), code: "APICK_NETWORK_ERROR")
        }
        return try handle(definition, isBinary: isBinary, raw: raw)
    }

    private func handle(_ definition: ApickService, isBinary: Bool, raw: ApickRawResponse) throws -> Outcome {
        let ok = raw.status >= 200 && raw.status < 300
        let contentType = (raw.headers["content-type"] ?? "").lowercased()
        let isJSON = contentType.contains("application/json") || contentType.contains("+json")

        if isBinary && !isJSON && ok {
            let type = contentType.split(separator: ";").first.map { $0.trimmingCharacters(in: .whitespaces) } ?? ""
            let name = Self.parseFilename(raw.headers["content-disposition"], fallback: definition.filename) ?? "result.bin"
            let meta = Self.meta(nil, raw.headers)
            return .binary(ApickBinary(bytes: raw.body, contentType: type.isEmpty ? "application/octet-stream" : type,
                                       filename: name, cost: meta.0, durationMs: meta.1))
        }

        var body: Any?
        if !raw.body.isEmpty {
            do {
                body = try JSONSerialization.jsonObject(with: raw.body, options: [.fragmentsAllowed])
            } catch {
                throw ApickError("APICK returned an unexpected response (HTTP \(raw.status)).", status: raw.status, code: "APICK_INVALID_RESPONSE")
            }
        }
        let root = body as? [String: Any]
        let data = root?["data"] as? [String: Any]
        let resultNode = root?["result"] as? [String: Any]
        let api = root?["api"] as? [String: Any]
        let failed = Self.truthy(data?["error"]) || Self.truthy(resultNode?["error"]) || (api?["success"] as? Bool) == false

        if isBinary && ok && !failed, let data = data, (data["pdf"] as? String) == "preparing" {
            throw ApickError("APICK has accepted the job but the PDF is not ready yet.", status: raw.status,
                             code: "APICK_PDF_PREPARING", serviceCode: "REGISTRY_PDF_PREPARING", jobId: data["job_id"] as? String)
        }
        if !ok || failed || isBinary {
            let retry = Double(raw.headers["retry-after"] ?? "")
            throw ApickError(Self.errorMessage(root) ?? "APICK request failed.", status: raw.status,
                             code: raw.status == 401 ? "APICK_AUTH_ERROR" : "APICK_API_ERROR",
                             serviceCode: Self.serviceCode(root), maintenanceWindow: data?["maintenance_window"] as? String,
                             retryAfter: (retry ?? 0) > 0 ? retry : nil)
        }
        let meta = Self.meta(api, raw.headers)
        let payload: Any? = root != nil && root!["data"] != nil ? root!["data"] : body
        return .json(ApickResponse(data: payload, cost: meta.0, durationMs: meta.1))
    }

    private static func truthy(_ value: Any?) -> Bool {
        guard let value = value, !(value is NSNull) else { return false }
        if let text = value as? String { return !text.isEmpty }
        if let flag = value as? Bool { return flag }
        if let number = value as? NSNumber { return number.doubleValue != 0 }
        return true
    }

    private static func number(_ value: Any?) -> Double? {
        if let number = value as? NSNumber { return number.doubleValue }
        if let text = value as? String { return Double(text) }
        return nil
    }

    private static func meta(_ api: [String: Any]?, _ headers: [String: String]) -> (Double?, Double?) {
        (number(api?["cost"] ?? headers["cost"]), number(api?["ms"] ?? headers["ms"]))
    }

    private static func errorMessage(_ root: [String: Any]?) -> String? {
        guard let root = root else { return nil }
        let candidates: [Any?] = [
            (root["data"] as? [String: Any])?["error"], (root["result"] as? [String: Any])?["error"],
            root["error"], root["message"], root["msg"]
        ]
        for candidate in candidates {
            if let text = (candidate as? String)?.trimmingCharacters(in: .whitespacesAndNewlines), !text.isEmpty { return text }
        }
        return nil
    }

    private static func serviceCode(_ root: [String: Any]?) -> String? {
        guard let root = root else { return nil }
        if let data = root["data"] as? [String: Any] {
            if let code = (data["code"] as? String) ?? (data["error_code"] as? String), !code.isEmpty { return code }
        }
        if let code = (root["result"] as? [String: Any])?["error_code"] as? String, !code.isEmpty { return code }
        return nil
    }

    private static func parseFilename(_ header: String?, fallback: String?) -> String? {
        guard let header = header else { return fallback }
        if let range = header.range(of: "filename\\*=UTF-8''([^;]+)", options: [.regularExpression, .caseInsensitive]) {
            let part = String(header[range]).replacingOccurrences(of: "filename*=UTF-8''", with: "", options: .caseInsensitive)
            return (part.removingPercentEncoding ?? part).replacingOccurrences(of: "/", with: "_").replacingOccurrences(of: "\\", with: "_")
        }
        if let range = header.range(of: "filename=\"?([^\";]+)\"?", options: [.regularExpression, .caseInsensitive]) {
            var part = String(header[range])
            if let eq = part.firstIndex(of: "=") { part = String(part[part.index(after: eq)...]) }
            part = part.trimmingCharacters(in: CharacterSet(charactersIn: "\" "))
            return part.replacingOccurrences(of: "/", with: "_").replacingOccurrences(of: "\\", with: "_")
        }
        return fallback
    }

    private func redact(_ text: String) -> String {
        text.replacingOccurrences(of: apiKey, with: "***")
    }
}
