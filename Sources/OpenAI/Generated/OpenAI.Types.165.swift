public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var vaultId: String
        public var name: String
        public var auth: OpenAI.VaultCredentialAuthResource
        public var metadata: [String: String]
        public var createdAt: Int64
        public var updatedAt: Int64

        public init(id: String, object: String, vaultId: String, name: String, auth: OpenAI.VaultCredentialAuthResource, metadata: [String: String], createdAt: Int64, updatedAt: Int64) {
            self.id = id
            self.object = object
            self.vaultId = vaultId
            self.name = name
            self.auth = auth
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension OpenAI {
    public enum RotateVaultCredentialAuthParam: Hashable, Sendable, JSON.Coded {
        indirect case rotateVaultCredentialAuthParamMcpOauth(OpenAI.RotateVaultCredentialAuthParamMcpOauth)
        indirect case rotateVaultCredentialAuthParamStaticBearer(OpenAI.RotateVaultCredentialAuthParamStaticBearer)
        indirect case rotateVaultCredentialAuthParamEnvironmentVariable(OpenAI.RotateVaultCredentialAuthParamEnvironmentVariable)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("static_bearer") {
                        return .rotateVaultCredentialAuthParamStaticBearer(try OpenAI.RotateVaultCredentialAuthParamStaticBearer.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("environment_variable") {
                        return .rotateVaultCredentialAuthParamEnvironmentVariable(try OpenAI.RotateVaultCredentialAuthParamEnvironmentVariable.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("mcp_oauth") {
                        return .rotateVaultCredentialAuthParamMcpOauth(try OpenAI.RotateVaultCredentialAuthParamMcpOauth.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .rotateVaultCredentialAuthParamMcpOauth(let value): try OpenAI.RotateVaultCredentialAuthParamMcpOauth.coder.json(value)
                    case .rotateVaultCredentialAuthParamStaticBearer(let value): try OpenAI.RotateVaultCredentialAuthParamStaticBearer.coder.json(value)
                    case .rotateVaultCredentialAuthParamEnvironmentVariable(let value): try OpenAI.RotateVaultCredentialAuthParamEnvironmentVariable.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedVaultCredentialResource: Hashable, Sendable, JSON.Coded {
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
    public struct VaultListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.VaultResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.VaultResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}
