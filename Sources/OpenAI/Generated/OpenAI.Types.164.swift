public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentalConfigOverridesParam: Hashable, Sendable, JSON.Coded {
        public var timeAwareness: Bool?

        public init(timeAwareness: Bool? = nil) {
            self.timeAwareness = timeAwareness
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedAgentResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.VaultCredentialResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.VaultCredentialResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    public enum CreateVaultCredentialAuthParam: Hashable, Sendable, JSON.Coded {
        indirect case createVaultCredentialAuthParamMcpOauth(OpenAI.CreateVaultCredentialAuthParamMcpOauth)
        indirect case createVaultCredentialAuthParamStaticBearer(OpenAI.CreateVaultCredentialAuthParamStaticBearer)
        indirect case createVaultCredentialAuthParamEnvironmentVariable(OpenAI.CreateVaultCredentialAuthParamEnvironmentVariable)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("environment_variable") {
                        return .createVaultCredentialAuthParamEnvironmentVariable(try OpenAI.CreateVaultCredentialAuthParamEnvironmentVariable.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("mcp_oauth") {
                        return .createVaultCredentialAuthParamMcpOauth(try OpenAI.CreateVaultCredentialAuthParamMcpOauth.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("static_bearer") {
                        return .createVaultCredentialAuthParamStaticBearer(try OpenAI.CreateVaultCredentialAuthParamStaticBearer.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .createVaultCredentialAuthParamMcpOauth(let value): try OpenAI.CreateVaultCredentialAuthParamMcpOauth.coder.json(value)
                    case .createVaultCredentialAuthParamStaticBearer(let value): try OpenAI.CreateVaultCredentialAuthParamStaticBearer.coder.json(value)
                    case .createVaultCredentialAuthParamEnvironmentVariable(let value): try OpenAI.CreateVaultCredentialAuthParamEnvironmentVariable.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
