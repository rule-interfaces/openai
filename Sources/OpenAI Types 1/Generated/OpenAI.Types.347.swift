public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallOutputExitOutcome: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.FunctionShellCallOutputExitOutcome.TypeValue
        public var exitCode: Int64

        public init(exitCode: Int64) {
            self.exitCode = exitCode
            self.type = .exit
        }

        private init(type: OpenAI.FunctionShellCallOutputExitOutcome.TypeValue, exitCode: Int64) {
            self.type = type
            self.exitCode = exitCode
        }
    }
}

extension OpenAI.FunctionShellCallOutputExitOutcome.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FunctionShellCallOutputExitOutcome {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exit
    }
}
