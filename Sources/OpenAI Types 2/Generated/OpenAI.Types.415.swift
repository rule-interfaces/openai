public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpTransportConfigParamStdio: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.McpTransportConfigParamStdio.TypeValue
        public var command: String
        public var cwd: String
        public var args: [String]?
        public var env: [String: String]?
        public var envVars: [String]?

        public init(command: String, cwd: String, args: [String]? = nil, env: [String: String]? = nil, envVars: [String]? = nil) {
            self.command = command
            self.cwd = cwd
            self.args = args
            self.env = env
            self.envVars = envVars
            self.type = .stdio
        }

        private init(type: OpenAI.McpTransportConfigParamStdio.TypeValue, command: String, cwd: String, args: [String]?, env: [String: String]?, envVars: [String]?) {
            self.type = type
            self.command = command
            self.cwd = cwd
            self.args = args
            self.env = env
            self.envVars = envVars
        }
    }
}

extension OpenAI.McpTransportConfigParamStdio.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.McpTransportConfigParamStdio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stdio
    }
}
