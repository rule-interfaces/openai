public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedMcpTransportResourceHttp: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedMcpTransportResourceHttp.TypeValue
        public var serverUrl: String
        public var headers: [String: String]

        public init(serverUrl: String, headers: [String: String]) {
            self.serverUrl = serverUrl
            self.headers = headers
            self.type = .http
        }

        private init(type: OpenAI.PersistedMcpTransportResourceHttp.TypeValue, serverUrl: String, headers: [String: String]) {
            self.type = type
            self.serverUrl = serverUrl
            self.headers = headers
        }
    }
}

extension OpenAI.PersistedMcpTransportResourceHttp.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedMcpTransportResourceHttp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}
