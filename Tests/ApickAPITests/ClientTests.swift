import XCTest
@testable import ApickAPI

final class ClientTests: XCTestCase {
    private let key = "test-key-1234567890"

    private func jsonResponse(_ object: Any, status: Int = 200, headers: [String: String] = [:]) -> ApickRawResponse {
        var all = ["content-type": "application/json; charset=utf-8"]
        for (name, value) in headers { all[name] = value }
        let data = try! JSONSerialization.data(withJSONObject: object)
        return ApickRawResponse(status: status, headers: all, body: data)
    }

    private final class Box { var requests: [ApickRequest] = [] }

    private func makeClient(_ response: ApickRawResponse, box: Box = Box()) throws -> (ApickClient, Box) {
        let client = try ApickClient(apiKey: key, transport: { request in
            box.requests.append(request)
            return response
        })
        return (client, box)
    }

    func testRequiresApiKey() {
        setenv("APICK_API_KEY", "", 1)
        XCTAssertThrowsError(try ApickClient())
    }

    func testRejectsInsecureBaseURL() {
        XCTAssertThrowsError(try ApickClient(apiKey: key, baseURL: "http://apick.app"))
    }

    func testJSONServiceSendsBearerAndJSONBody() async throws {
        let response = jsonResponse(["data": ["title": "제목"], "api": ["success": true, "cost": 30, "ms": 840]])
        let (client, box) = try makeClient(response)
        let result = try await client.webScrape(["url": "https://example.com", "formats": ["markdown"]], idempotencyKey: "job-1")
        XCTAssertEqual(result.dictionary?["title"] as? String, "제목")
        XCTAssertEqual(result.cost, 30)
        XCTAssertEqual(result.durationMs, 840)
        let request = box.requests[0]
        XCTAssertEqual(request.method, "POST")
        XCTAssertEqual(request.url.absoluteString, "https://apick.app/rest/web_scrape")
        XCTAssertEqual(request.headers["Authorization"], "Bearer \(key)")
        XCTAssertEqual(request.headers["Content-Type"], "application/json")
        XCTAssertEqual(request.headers["X-Idempotency-Key"], "job-1")
        let sent = try JSONSerialization.jsonObject(with: request.body!) as! [String: Any]
        XCTAssertEqual(sent["url"] as? String, "https://example.com")
    }

    func testMultipartNestedFieldsAndFiles() async throws {
        let (client, box) = try makeClient(jsonResponse(["data": ["ok": 1]]))
        let file = ApickFile(bytes: Data("PNGDATA".utf8), filename: "a\"b.png", contentType: "image/png")
        _ = try await client.businessDetails(["biz_no": "1234567890", "extra": ["a": ["b": "c"]], "flag": true, "file": file])
        let request = box.requests[0]
        XCTAssertTrue(request.headers["Content-Type"]!.hasPrefix("multipart/form-data; boundary="))
        let body = String(data: request.body!, encoding: .utf8)!
        XCTAssertTrue(body.contains("name=\"biz_no\"\r\n\r\n1234567890"))
        XCTAssertTrue(body.contains("name=\"extra[a][b]\"\r\n\r\nc"))
        XCTAssertTrue(body.contains("name=\"flag\"\r\n\r\ntrue"))
        XCTAssertTrue(body.contains("filename=\"a%22b.png\""))
        XCTAssertTrue(body.contains("Content-Type: image/png\r\n\r\nPNGDATA"))
    }

    func testGetServiceUsesQueryString() async throws {
        let (client, box) = try makeClient(jsonResponse(["data": ["status": "completed"]]))
        _ = try await client.getWebJob(["job_id": "abc 123"])
        let request = box.requests[0]
        XCTAssertEqual(request.method, "GET")
        XCTAssertEqual(request.url.absoluteString, "https://apick.app/rest/web_jobs/status?job_id=abc%20123")
        XCTAssertNil(request.body)
    }

    func testBinaryServiceReturnsFile() async throws {
        let raw = ApickRawResponse(status: 200,
                                   headers: ["content-type": "image/png", "content-disposition": "attachment; filename=\"masked-1.png\""],
                                   body: Data([0x89, 0x50]))
        let (client, _) = try makeClient(raw)
        let result = try await client.maskResidentNumber(["file": ApickFile(bytes: Data("x".utf8), filename: "id.png")])
        XCTAssertEqual(result.bytes, Data([0x89, 0x50]))
        XCTAssertEqual(result.contentType, "image/png")
        XCTAssertEqual(result.filename, "masked-1.png")
    }

    func testAuthError() async throws {
        let response = jsonResponse(["result": ["error": "bad key", "error_code": "INVALID_KEY"]], status: 401, headers: ["retry-after": "7"])
        let (client, _) = try makeClient(response)
        do {
            _ = try await client.webScrape(["url": "https://example.com"])
            XCTFail("expected error")
        } catch let error as ApickError {
            XCTAssertEqual(error.status, 401)
            XCTAssertEqual(error.code, "APICK_AUTH_ERROR")
            XCTAssertEqual(error.serviceCode, "INVALID_KEY")
            XCTAssertEqual(error.retryAfter, 7)
        }
    }

    func testBodyLevelFailure() async throws {
        let response = jsonResponse(["data": ["error": "조회 실패", "code": "NOT_FOUND"], "api": ["success": false]])
        let (client, _) = try makeClient(response)
        do {
            _ = try await client.webScrape(["url": "https://example.com"])
            XCTFail("expected error")
        } catch let error as ApickError {
            XCTAssertEqual(error.message, "조회 실패")
            XCTAssertEqual(error.code, "APICK_API_ERROR")
            XCTAssertEqual(error.serviceCode, "NOT_FOUND")
        }
    }

    func testTransportErrors() async throws {
        let timeoutClient = try ApickClient(apiKey: "secret-key-zzz", transport: { _ in throw ApickTransportError("slow", timedOut: true) })
        do { _ = try await timeoutClient.webScrape(["url": "x"]); XCTFail() } catch let error as ApickError {
            XCTAssertEqual(error.code, "APICK_TIMEOUT")
        }
        let networkClient = try ApickClient(apiKey: "secret-key-zzz", transport: { _ in throw ApickTransportError("connect failed for secret-key-zzz") })
        do { _ = try await networkClient.webScrape(["url": "x"]); XCTFail() } catch let error as ApickError {
            XCTAssertEqual(error.code, "APICK_NETWORK_ERROR")
            XCTAssertFalse(error.message.contains("secret-key-zzz"))
        }
    }

    func testUnknownServiceAndTableSize() async throws {
        XCTAssertGreaterThanOrEqual(ApickService.table.count, 200)
        let (client, box) = try makeClient(jsonResponse(["data": [:]]))
        do { _ = try await client.callJSON("doesNotExist"); XCTFail() } catch is ApickError {}
        XCTAssertTrue(box.requests.isEmpty)
    }
}
