public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultCredentialNetworkingResourceLimited: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.VaultCredentialNetworkingResourceLimited.TypeValue
        public var allowedHosts: [String]

        public init(allowedHosts: [String]) {
            self.allowedHosts = allowedHosts
            self.type = .limited
        }

        private init(type: OpenAI.VaultCredentialNetworkingResourceLimited.TypeValue, allowedHosts: [String]) {
            self.type = type
            self.allowedHosts = allowedHosts
        }
    }
}

extension OpenAI.VaultCredentialNetworkingResourceLimited.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VaultCredentialNetworkingResourceLimited {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case limited
    }
}
