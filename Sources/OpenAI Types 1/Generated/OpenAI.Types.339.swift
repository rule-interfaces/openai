public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCallOutputTimeoutOutcome: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaFunctionShellCallOutputTimeoutOutcome.TypeValue

        public init() {
            self.type = .timeout
        }

        private init(type: OpenAI.BetaFunctionShellCallOutputTimeoutOutcome.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaFunctionShellCallOutputTimeoutOutcome.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFunctionShellCallOutputTimeoutOutcome {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeout
    }
}
