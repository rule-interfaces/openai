public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupCommandResource: Hashable, Sendable, JSON.Coded {
        public var command: String
        public var cwd: String?

        public init(command: String, cwd: String? = nil) {
            self.command = command
            self.cwd = cwd
        }
    }
}
