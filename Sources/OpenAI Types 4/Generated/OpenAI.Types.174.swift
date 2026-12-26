public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallOutputContentParam: Hashable, Sendable, JSON.Coded {
        public var stdout: String
        public var stderr: String
        public var outcome: OpenAI.FunctionShellCallOutputOutcomeParam

        public init(stdout: String, stderr: String, outcome: OpenAI.FunctionShellCallOutputOutcomeParam) {
            self.stdout = stdout
            self.stderr = stderr
            self.outcome = outcome
        }
    }
}
