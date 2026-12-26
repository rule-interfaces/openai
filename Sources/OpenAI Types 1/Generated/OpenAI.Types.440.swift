public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCallOutputExitOutcomeParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaFunctionShellCallOutputExitOutcomeParam.TypeValue
        public var exitCode: Int64

        public init(exitCode: Int64) {
            self.exitCode = exitCode
            self.type = .exit
        }

        private init(type: OpenAI.BetaFunctionShellCallOutputExitOutcomeParam.TypeValue, exitCode: Int64) {
            self.type = type
            self.exitCode = exitCode
        }
    }
}

extension OpenAI.BetaFunctionShellCallOutputExitOutcomeParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFunctionShellCallOutputExitOutcomeParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exit
    }
}
