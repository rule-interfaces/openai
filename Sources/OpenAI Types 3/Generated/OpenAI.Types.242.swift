public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaContainerNetworkPolicyAllowlistParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaContainerNetworkPolicyAllowlistParam.TypeValue
        public var allowedDomains: [String]
        public var domainSecrets: [OpenAI.BetaContainerNetworkPolicyDomainSecretParam]?

        public init(allowedDomains: [String], domainSecrets: [OpenAI.BetaContainerNetworkPolicyDomainSecretParam]? = nil) {
            self.allowedDomains = allowedDomains
            self.domainSecrets = domainSecrets
            self.type = .allowlist
        }

        private init(type: OpenAI.BetaContainerNetworkPolicyAllowlistParam.TypeValue, allowedDomains: [String], domainSecrets: [OpenAI.BetaContainerNetworkPolicyDomainSecretParam]?) {
            self.type = type
            self.allowedDomains = allowedDomains
            self.domainSecrets = domainSecrets
        }
    }
}

extension OpenAI.BetaContainerNetworkPolicyAllowlistParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaContainerNetworkPolicyAllowlistParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowlist
    }
}
