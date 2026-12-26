public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedMcpTransportResourceStdio: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedMcpTransportResourceStdio.TypeValue
        public var command: String
        public var args: [String]
        public var cwd: String
        public var envVars: [String]

        public init(command: String, args: [String], cwd: String, envVars: [String]) {
            self.command = command
            self.args = args
            self.cwd = cwd
            self.envVars = envVars
            self.type = .stdio
        }

        private init(type: OpenAI.PersistedMcpTransportResourceStdio.TypeValue, command: String, args: [String], cwd: String, envVars: [String]) {
            self.type = type
            self.command = command
            self.args = args
            self.cwd = cwd
            self.envVars = envVars
        }
    }
}

extension OpenAI.PersistedMcpTransportResourceStdio.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedMcpTransportResourceStdio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stdio
    }
}
