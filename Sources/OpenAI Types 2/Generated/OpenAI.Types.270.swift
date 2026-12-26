public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationErrorBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ModerationErrorBody.TypeValue
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
            self.type = .error
        }

        private init(type: OpenAI.ModerationErrorBody.TypeValue, code: String, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI.ModerationErrorBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ModerationErrorBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
