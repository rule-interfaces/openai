public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedMcpTransportConfigParamHttp: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedMcpTransportConfigParamHttp.TypeValue
        public var serverUrl: String
        public var headers: [String: String]?

        public init(serverUrl: String, headers: [String: String]? = nil) {
            self.serverUrl = serverUrl
            self.headers = headers
            self.type = .http
        }

        private init(type: OpenAI.PersistedMcpTransportConfigParamHttp.TypeValue, serverUrl: String, headers: [String: String]?) {
            self.type = type
            self.serverUrl = serverUrl
            self.headers = headers
        }
    }
}

extension OpenAI.PersistedMcpTransportConfigParamHttp.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedMcpTransportConfigParamHttp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}
