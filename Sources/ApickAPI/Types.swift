import Foundation

/// 서비스 정의(생성된 표에서 사용).
public struct ApickService {
    public enum Output { case json, binary }
    public let endpoint: String
    public let output: Output
    public let method: String
    public let json: Bool
    public let timeoutMs: Int
    public let filename: String?
}

/// JSON 성공 응답. `data` 는 응답의 data 항목이고 `cost`(포인트)와 `durationMs` 는 메타 정보입니다.
public struct ApickResponse {
    public let data: Any?
    public let cost: Double?
    public let durationMs: Double?

    /// data 를 딕셔너리로 읽습니다.
    public var dictionary: [String: Any]? { data as? [String: Any] }
}

/// 파일(이미지·PDF 등) 응답.
public struct ApickBinary {
    public let bytes: Data
    public let contentType: String
    public let filename: String
    public let cost: Double?
    public let durationMs: Double?

    public func save(to url: URL) throws {
        try bytes.write(to: url)
    }
}

/// 파일 업로드 값. 매개변수 딕셔너리의 값으로 넣으면 멀티파트 파일로 전송됩니다.
public struct ApickFile {
    public let bytes: Data
    public let filename: String
    public let contentType: String

    public init(bytes: Data, filename: String, contentType: String = "application/octet-stream") {
        self.bytes = bytes
        self.filename = filename
        self.contentType = contentType
    }

    public init(contentsOf url: URL, filename: String? = nil, contentType: String? = nil) throws {
        let name = filename ?? url.lastPathComponent
        self.init(bytes: try Data(contentsOf: url), filename: name,
                  contentType: contentType ?? ApickFile.guess(name))
    }

    static func guess(_ name: String) -> String {
        let map = [
            "png": "image/png", "jpg": "image/jpeg", "jpeg": "image/jpeg", "webp": "image/webp",
            "bmp": "image/bmp", "gif": "image/gif", "pdf": "application/pdf",
            "docx": "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
            "mp3": "audio/mpeg", "wav": "audio/wav", "mp4": "video/mp4"
        ]
        return map[(name as NSString).pathExtension.lowercased()] ?? "application/octet-stream"
    }
}

/// API 호출 실패. `code` 는 APICK_AUTH_ERROR, APICK_API_ERROR, APICK_TIMEOUT,
/// APICK_NETWORK_ERROR, APICK_INVALID_RESPONSE, APICK_PDF_PREPARING 중 하나입니다.
public struct ApickError: Error, CustomStringConvertible {
    public let message: String
    public let status: Int
    public let code: String
    public let serviceCode: String?
    public let maintenanceWindow: String?
    public let retryAfter: Double?
    public let jobId: String?

    public var description: String { "ApickError(\(code)): \(message)" }

    init(_ message: String, status: Int = 0, code: String = "APICK_API_ERROR", serviceCode: String? = nil,
         maintenanceWindow: String? = nil, retryAfter: Double? = nil, jobId: String? = nil) {
        self.message = message
        self.status = status
        self.code = code
        self.serviceCode = serviceCode
        self.maintenanceWindow = maintenanceWindow
        self.retryAfter = retryAfter
        self.jobId = jobId
    }
}

/// 전송 계층이 돌려주는 원시 응답.
public struct ApickRawResponse {
    public let status: Int
    public let headers: [String: String]
    public let body: Data

    public init(status: Int, headers: [String: String], body: Data) {
        self.status = status
        self.headers = headers
        self.body = body
    }
}

/// 전송 계층이 던지는 오류. 시간 초과면 `timedOut` 이 참입니다.
public struct ApickTransportError: Error {
    public let message: String
    public let timedOut: Bool

    public init(_ message: String, timedOut: Bool = false) {
        self.message = message
        self.timedOut = timedOut
    }
}

/// 요청 하나의 내용.
public struct ApickRequest {
    public let method: String
    public let url: URL
    public let headers: [String: String]
    public let body: Data?
    public let timeout: TimeInterval
}

/// 직접 만든 전송 계층(시험·프록시 등)을 끼울 때 구현합니다.
public typealias ApickTransport = (ApickRequest) async throws -> ApickRawResponse
