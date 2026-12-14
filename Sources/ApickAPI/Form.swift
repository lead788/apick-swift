import Foundation

/// 매개변수를 쿼리 문자열이나 멀티파트 본문으로 바꿉니다. 중첩 값은 name[key][key] 형식으로 펼칩니다.
enum ApickForm {
    enum Part {
        case text(String)
        case file(ApickFile)
    }

    private static let forbidden: Set<String> = ["__proto__", "prototype", "constructor"]
    private static let queryAllowed: CharacterSet = {
        var set = CharacterSet.alphanumerics
        set.insert(charactersIn: "-._~")
        return set
    }()

    static func query(_ params: [String: Any]) throws -> String {
        try flatten(params, typed: false).map { name, part in
            guard case .text(let value) = part else {
                throw ApickError("Files cannot be sent in a query string.", code: "APICK_API_ERROR")
            }
            let key = name.addingPercentEncoding(withAllowedCharacters: queryAllowed) ?? name
            let val = value.addingPercentEncoding(withAllowedCharacters: queryAllowed) ?? value
            return key + "=" + val
        }.joined(separator: "&")
    }

    /// Content-Type 과 본문을 돌려줍니다.
    static func multipart(_ params: [String: Any], endpoint: String) throws -> (String, Data) {
        let boundary = "----apick" + UUID().uuidString.replacingOccurrences(of: "-", with: "").lowercased()
        var body = Data()
        func add(_ text: String) { body.append(Data(text.utf8)) }
        for (name, part) in try flatten(params, typed: endpoint == "/rest/json_to_excel") {
            add("--\(boundary)\r\n")
            switch part {
            case .file(let file):
                add("Content-Disposition: form-data; name=\"\(escape(name))\"; filename=\"\(escape(file.filename))\"\r\n")
                add("Content-Type: \(file.contentType)\r\n\r\n")
                body.append(file.bytes)
                add("\r\n")
            case .text(let value):
                add("Content-Disposition: form-data; name=\"\(escape(name))\"\r\n\r\n\(value)\r\n")
            }
        }
        add("--\(boundary)--\r\n")
        return ("multipart/form-data; boundary=\(boundary)", body)
    }

    private static func escape(_ text: String) -> String {
        text.replacingOccurrences(of: "\"", with: "%22")
            .replacingOccurrences(of: "\r", with: "%0D")
            .replacingOccurrences(of: "\n", with: "%0A")
    }

    static func flatten(_ params: [String: Any], typed: Bool) throws -> [(String, Part)] {
        var out: [(String, Part)] = []
        for key in params.keys.sorted() {
            try visit(params[key] as Any, path: [key], typed: typed, out: &out)
        }
        return out
    }

    private static func brackets(_ path: [String]) -> String {
        path.map { "[\($0)]" }.joined()
    }

    private static func isNull(_ value: Any) -> Bool {
        if value is NSNull { return true }
        let mirror = Mirror(reflecting: value)
        return mirror.displayStyle == .optional && mirror.children.isEmpty
    }

    private static func unwrap(_ value: Any) -> Any {
        let mirror = Mirror(reflecting: value)
        if mirror.displayStyle == .optional, let child = mirror.children.first { return unwrap(child.value) }
        return value
    }

    private static func visit(_ raw: Any, path: [String], typed: Bool, out: inout [(String, Part)]) throws {
        if path.count > 12 { throw ApickError("Invalid form field path.") }
        for key in path where forbidden.contains(key) || key.contains("[") || key.contains("]") {
            throw ApickError("Invalid form field path.")
        }
        let name = path[0] + brackets(Array(path.dropFirst()))
        let marker = "__apick_type" + brackets(path)
        let cell = typed && path[0] == "data_list"

        if isNull(raw) {
            if cell {
                out.append((marker, .text("null")))
                out.append((name, .text("")))
            }
            return
        }
        let value = unwrap(raw)
        if let file = value as? ApickFile {
            out.append((name, .file(file)))
            return
        }
        if let dict = value as? [String: Any], !dict.isEmpty {
            if cell { out.append((marker, .text("object"))) }
            for key in dict.keys.sorted() { try visit(dict[key] as Any, path: path + [key], typed: typed, out: &out) }
            return
        }
        if let array = value as? [Any], !array.isEmpty {
            if cell { out.append((marker, .text("array"))) }
            for (index, item) in array.enumerated() { try visit(item, path: path + [String(index)], typed: typed, out: &out) }
            return
        }
        if value is [String: Any] || value is [Any] {
            if cell { out.append((marker, .text("array"))); out.append((name, .text(""))) }
            return
        }
        if let text = value as? String {
            out.append((name, .text(text)))
            return
        }
        // Bool 은 NSNumber 와 구분합니다.
        if let flag = value as? Bool, type(of: value) == Bool.self {
            if cell { out.append((marker, .text("boolean"))) }
            out.append((name, .text(flag ? "true" : "false")))
            return
        }
        if cell { out.append((marker, .text("number"))) }
        out.append((name, .text(String(describing: value))))
    }
}
