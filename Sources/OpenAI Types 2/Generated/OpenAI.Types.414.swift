public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpTransportConfigParamHttp: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.McpTransportConfigParamHttp.TypeValue
        public var serverUrl: String
        public var authorization: String?
        public var headers: [String: String]?

        public init(serverUrl: String, authorization: String? = nil, headers: [String: String]? = nil) {
            self.serverUrl = serverUrl
            self.authorization = authorization
            self.headers = headers
            self.type = .http
        }

        private init(type: OpenAI.McpTransportConfigParamHttp.TypeValue, serverUrl: String, authorization: String?, headers: [String: String]?) {
            self.type = type
            self.serverUrl = serverUrl
            self.authorization = authorization
            self.headers = headers
        }
    }
}

extension OpenAI.McpTransportConfigParamHttp.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.McpTransportConfigParamHttp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}
