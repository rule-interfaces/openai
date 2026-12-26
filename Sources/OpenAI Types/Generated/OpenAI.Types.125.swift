public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAI {
    public enum VaultCredentialAuthResource: Hashable, Sendable, JSON.Coded {
        indirect case vaultCredentialAuthResourceMcpOauth(OpenAI.VaultCredentialAuthResourceMcpOauth)
        indirect case vaultCredentialAuthResourceStaticBearer(OpenAI.VaultCredentialAuthResourceStaticBearer)
        indirect case vaultCredentialAuthResourceEnvironmentVariable(OpenAI.VaultCredentialAuthResourceEnvironmentVariable)
        case other(JSON)
    }
}

extension OpenAI.VaultCredentialAuthResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("environment_variable") {
                    return .vaultCredentialAuthResourceEnvironmentVariable(try OpenAI.VaultCredentialAuthResourceEnvironmentVariable.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("mcp_oauth") { return .vaultCredentialAuthResourceMcpOauth(try OpenAI.VaultCredentialAuthResourceMcpOauth.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("static_bearer") {
                    return .vaultCredentialAuthResourceStaticBearer(try OpenAI.VaultCredentialAuthResourceStaticBearer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vaultCredentialAuthResourceMcpOauth(let value): try OpenAI.VaultCredentialAuthResourceMcpOauth.coder.json(value)
                case .vaultCredentialAuthResourceStaticBearer(let value): try OpenAI.VaultCredentialAuthResourceStaticBearer.coder.json(value)
                case .vaultCredentialAuthResourceEnvironmentVariable(let value): try OpenAI.VaultCredentialAuthResourceEnvironmentVariable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
