public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceAutomations: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceMemory: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var storeId: String?
        public var memoryStoreId: String?
        public var instructions: String?

        public init(type: String, storeId: String? = nil, memoryStoreId: String? = nil, instructions: String? = nil) {
            self.type = type
            self.storeId = storeId
            self.memoryStoreId = memoryStoreId
            self.instructions = instructions
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceHistory: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var storeId: String?

        public init(type: String, storeId: String? = nil) {
            self.type = type
            self.storeId = storeId
        }
    }
}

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
