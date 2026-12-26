public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallOutputTimeoutOutcome: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.FunctionShellCallOutputTimeoutOutcome.TypeValue

        public init() {
            self.type = .timeout
        }

        private init(type: OpenAI.FunctionShellCallOutputTimeoutOutcome.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.FunctionShellCallOutputTimeoutOutcome.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FunctionShellCallOutputTimeoutOutcome {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeout
    }
}
