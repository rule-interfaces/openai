public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShellCallOutputDelta: Hashable, Sendable, JSON.Coded {
        public var stdout: String?
        public var stderr: String?

        public init(stdout: String? = nil, stderr: String? = nil) {
            self.stdout = stdout
            self.stderr = stderr
        }
    }
}
