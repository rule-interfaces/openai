public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPError: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.HTTPError.TypeValue
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
            self.type = .httpError
        }

        private init(type: OpenAI.HTTPError.TypeValue, code: Int64, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI.HTTPError.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.HTTPError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpError = "http_error"
    }
}
