public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluationErrorResource: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentParamNone: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EnvironmentParamNone.TypeValue

        public init() {
            self.type = .none
        }

        private init(type: OpenAI.EnvironmentParamNone.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.EnvironmentParamNone.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EnvironmentParamNone {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}
