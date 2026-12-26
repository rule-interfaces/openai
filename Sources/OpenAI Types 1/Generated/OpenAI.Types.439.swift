public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCallOutputTimeoutOutcomeParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaFunctionShellCallOutputTimeoutOutcomeParam.TypeValue

        public init() {
            self.type = .timeout
        }

        private init(type: OpenAI.BetaFunctionShellCallOutputTimeoutOutcomeParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaFunctionShellCallOutputTimeoutOutcomeParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFunctionShellCallOutputTimeoutOutcomeParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeout
    }
}
