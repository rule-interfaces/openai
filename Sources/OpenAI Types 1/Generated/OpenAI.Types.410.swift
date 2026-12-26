public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallOutputTimeoutOutcomeParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.FunctionShellCallOutputTimeoutOutcomeParam.TypeValue

        public init() {
            self.type = .timeout
        }

        private init(type: OpenAI.FunctionShellCallOutputTimeoutOutcomeParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.FunctionShellCallOutputTimeoutOutcomeParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FunctionShellCallOutputTimeoutOutcomeParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeout
    }
}
