public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedMcpTransportConfigParamStdio: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedMcpTransportConfigParamStdio.TypeValue
        public var command: String
        public var cwd: String
        public var args: [String]?
        public var envVars: [String]?

        public init(command: String, cwd: String, args: [String]? = nil, envVars: [String]? = nil) {
            self.command = command
            self.cwd = cwd
            self.args = args
            self.envVars = envVars
            self.type = .stdio
        }

        private init(type: OpenAI.PersistedMcpTransportConfigParamStdio.TypeValue, command: String, cwd: String, args: [String]?, envVars: [String]?) {
            self.type = type
            self.command = command
            self.cwd = cwd
            self.args = args
            self.envVars = envVars
        }
    }
}

extension OpenAI.PersistedMcpTransportConfigParamStdio.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedMcpTransportConfigParamStdio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stdio
    }
}
