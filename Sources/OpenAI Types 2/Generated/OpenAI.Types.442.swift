public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpTransportResourceHttp: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.McpTransportResourceHttp.TypeValue
        public var serverUrl: String

        public init(serverUrl: String) {
            self.serverUrl = serverUrl
            self.type = .http
        }

        private init(type: OpenAI.McpTransportResourceHttp.TypeValue, serverUrl: String) {
            self.type = type
            self.serverUrl = serverUrl
        }
    }
}

extension OpenAI.McpTransportResourceHttp.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.McpTransportResourceHttp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}
