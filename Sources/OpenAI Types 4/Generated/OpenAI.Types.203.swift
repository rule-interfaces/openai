public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum VaultCredentialNetworkingParam: Hashable, Sendable, JSON.Coded {
        indirect case vaultCredentialNetworkingParamUnrestricted(OpenAI.VaultCredentialNetworkingParamUnrestricted)
        indirect case vaultCredentialNetworkingParamLimited(OpenAI.VaultCredentialNetworkingParamLimited)
        case other(JSON)
    }
}

extension OpenAI.VaultCredentialNetworkingParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("limited") { return .vaultCredentialNetworkingParamLimited(try OpenAI.VaultCredentialNetworkingParamLimited.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("unrestricted") {
                    return .vaultCredentialNetworkingParamUnrestricted(try OpenAI.VaultCredentialNetworkingParamUnrestricted.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .vaultCredentialNetworkingParamUnrestricted(let value): try OpenAI.VaultCredentialNetworkingParamUnrestricted.coder.json(value)
                case .vaultCredentialNetworkingParamLimited(let value): try OpenAI.VaultCredentialNetworkingParamLimited.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
