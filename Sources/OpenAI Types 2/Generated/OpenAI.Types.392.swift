public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialNetworkingParamLimited: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.VaultCredentialNetworkingParamLimited.TypeValue
        public var allowedHosts: [String]

        public init(allowedHosts: [String]) {
            self.allowedHosts = allowedHosts
            self.type = .limited
        }

        private init(type: OpenAI.VaultCredentialNetworkingParamLimited.TypeValue, allowedHosts: [String]) {
            self.type = type
            self.allowedHosts = allowedHosts
        }
    }
}

extension OpenAI.VaultCredentialNetworkingParamLimited.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VaultCredentialNetworkingParamLimited {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case limited
    }
}
