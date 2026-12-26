public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum VaultCredentialNetworkingResource: Hashable, Sendable, JSON.Coded {
        indirect case vaultCredentialNetworkingResourceUnrestricted(OpenAI.VaultCredentialNetworkingResourceUnrestricted)
        indirect case vaultCredentialNetworkingResourceLimited(OpenAI.VaultCredentialNetworkingResourceLimited)
        case other(JSON)
    }
}

extension OpenAI.VaultCredentialNetworkingResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("limited") {
                    return .vaultCredentialNetworkingResourceLimited(try OpenAI.VaultCredentialNetworkingResourceLimited.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("unrestricted") {
                    return .vaultCredentialNetworkingResourceUnrestricted(try OpenAI.VaultCredentialNetworkingResourceUnrestricted.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vaultCredentialNetworkingResourceUnrestricted(let value): try OpenAI.VaultCredentialNetworkingResourceUnrestricted.coder.json(value)
                case .vaultCredentialNetworkingResourceLimited(let value): try OpenAI.VaultCredentialNetworkingResourceLimited.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
