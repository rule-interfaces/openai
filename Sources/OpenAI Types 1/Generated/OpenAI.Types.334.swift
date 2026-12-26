public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellActionParam: Hashable, Sendable, JSON.Coded {
        public var commands: [String]
        public var timeoutMs: Int64?
        public var maxOutputLength: Int64?

        public init(commands: [String], timeoutMs: Int64? = nil, maxOutputLength: Int64? = nil) {
            self.commands = commands
            self.timeoutMs = timeoutMs
            self.maxOutputLength = maxOutputLength
        }
    }
}
