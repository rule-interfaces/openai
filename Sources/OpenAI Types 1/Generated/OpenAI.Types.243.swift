public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaModerationErrorBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaModerationErrorBody.TypeValue
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
            self.type = .error
        }

        private init(type: OpenAI.BetaModerationErrorBody.TypeValue, code: String, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI.BetaModerationErrorBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaModerationErrorBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
