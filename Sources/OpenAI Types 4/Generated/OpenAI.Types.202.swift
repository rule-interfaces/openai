public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMcpOauthRefreshParam: Hashable, Sendable, JSON.Coded {
        public var tokenEndpoint: String
        public var clientId: String
        public var refreshToken: String
        public var tokenEndpointAuth: OpenAI.CreateMcpOauthTokenEndpointAuthParam
        public var resource: String?
        public var scope: String?

        public init(tokenEndpoint: String, clientId: String, refreshToken: String, tokenEndpointAuth: OpenAI.CreateMcpOauthTokenEndpointAuthParam, resource: String? = nil, scope: String? = nil) {
            self.tokenEndpoint = tokenEndpoint
            self.clientId = clientId
            self.refreshToken = refreshToken
            self.tokenEndpointAuth = tokenEndpointAuth
            self.resource = resource
            self.scope = scope
        }
    }
}
