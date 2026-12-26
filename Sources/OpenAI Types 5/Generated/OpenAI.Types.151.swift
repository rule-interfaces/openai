public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateMcpOauthRefreshParam: Hashable, Sendable, JSON.Coded {
        public var refreshToken: String?
        public var scope: String?
        public var tokenEndpointAuth: OpenAI.RotateMcpOauthTokenEndpointAuthParam?

        public init(refreshToken: String? = nil, scope: String? = nil, tokenEndpointAuth: OpenAI.RotateMcpOauthTokenEndpointAuthParam? = nil) {
            self.refreshToken = refreshToken
            self.scope = scope
            self.tokenEndpointAuth = tokenEndpointAuth
        }
    }
}
