# apick-swift — 에이픽 API Swift 클라이언트 / APICK API client for Swift

[![ci](https://github.com/lead788/apick-swift/actions/workflows/ci.yml/badge.svg)](https://github.com/lead788/apick-swift/actions/workflows/ci.yml)
[![license: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

사업자 정보 조회, 신분증 진위확인, OCR, 웹페이지→Markdown 변환, 택배 조회, 등기 발급 등 **에이픽 RESTful API 220여 개**를 인증키만 넣어 호출하는 Swift 패키지입니다. `URLSession`과 async/await 만 쓰며 외부 의존성이 없습니다(macOS·iOS·Linux).

A dependency-free Swift package for the **220+ APICK REST services**, built on `URLSession` and async/await.

- 인증키 발급 / Get a key: <https://apick.app>
- 개발가이드 / API docs: <https://apick.app/dev_guide>
- 요구 사항 / Requires: Swift 5.7+, macOS 12 / iOS 15 or later (Linux supported)

> iOS·macOS 앱에 인증키를 넣어 배포하면 키가 노출됩니다. 서버(백엔드)에서 호출하는 것을 권장합니다. / Do not ship your key inside a distributed app; call from your backend.

## 설치 / Install

Swift Package Manager:

```swift
.package(url: "https://github.com/lead788/apick-swift.git", from: "1.0.0")
```

```swift
.target(name: "MyApp", dependencies: [.product(name: "ApickAPI", package: "apick-swift")])
```

## 사용법 / Usage

```swift
import ApickAPI

let apick = try ApickClient(apiKey: "발급받은_인증키")   // 또는 환경변수 APICK_API_KEY / or APICK_API_KEY

// 서비스마다 같은 이름의 메서드가 있습니다. 매개변수는 REST 필드 이름 그대로 넣습니다.
let result = try await apick.businessDetails(["biz_no": "4398700761"])
print(result.dictionary ?? [:])
print("차감 포인트:", result.cost ?? 0)                  // cost, durationMs

// 웹페이지를 Markdown 으로 / Web page to Markdown
let page = try await apick.webScrape(["url": "https://example.com"])

// 이름으로 호출할 수도 있습니다. / Call by name
_ = try await apick.callJSON("trackParcelAuto", ["trackingNumber": "123456789012"])
```

### 파일을 받는 서비스 / Services that return files

```swift
let file = try await apick.maskResidentNumber(["file": try ApickFile(contentsOf: URL(fileURLWithPath: "id.jpg"))])
try file.save(to: URL(fileURLWithPath: "masked.png"))   // bytes, contentType, filename
```

### 멱등키 / Idempotency key

```swift
// 접수형 서비스는 본문 필드 idempotency_key 를 받습니다. / job services take a body field
_ = try await apick.createRegistryRealestateJob(["pin": "...", "idempotency_key": "order-20261215-1"])
// 헤더 방식(X-Idempotency-Key)이 필요한 서비스 / header form
_ = try await apick.webScrape(["url": "https://example.com"], idempotencyKey: "order-20261215-2")
```

같은 멱등키는 한 번만 차감됩니다. / The same key is charged once.

## 오류 / Errors

실패하면 `ApickError` 를 던집니다.

| `code` | 의미 / Meaning |
|---|---|
| `APICK_AUTH_ERROR` | 인증키 오류(HTTP 401) / invalid key |
| `APICK_API_ERROR` | 서비스 오류. `serviceCode` 에 기계 판독 코드 / service error with machine code |
| `APICK_TIMEOUT` | 시간 초과 / timed out |
| `APICK_NETWORK_ERROR` | 연결 실패(메시지에서 인증키는 가려집니다) / connection failure (key is redacted) |
| `APICK_INVALID_RESPONSE` | JSON 이 아닌 응답 / non-JSON response |
| `APICK_PDF_PREPARING` | PDF 준비 중. `jobId` 로 잠시 뒤 다시 조회 / PDF not ready yet |

```swift
do {
    _ = try await apick.businessDetails(["biz_no": "0000000000"])
} catch let error as ApickError {
    print(error.status, error.code, error.serviceCode ?? "", error.message)
}
```

## FAQ

**서비스 목록은 어디서 보나요? / Where is the service list?** `ApickService.table` 또는 [개발가이드](https://apick.app/dev_guide).

**테스트는 과금되나요? / Are test calls billed?** 각 서비스의 `/rest/<서비스>/test` 경로는 고정 응답을 돌려주며 과금되지 않습니다. / Each service has a free `/test` path that returns a fixed sample.

**사용자 지정 전송 계층? / Custom transport?** `ApickClient(apiKey:transport:)` 에 클로저를 넘기면 됩니다(시험에서도 이렇게 씁니다). / Pass a closure as `transport`.

## 개발 / Development

```bash
swift build
swift test
```

`ServiceTable.swift`, `Methods.swift` 는 자동 생성 파일입니다. 직접 고치지 마세요.

## 보안 / Security

[SECURITY.md](SECURITY.md) 를 참고하세요.

## 라이선스 / License

MIT
