public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerNetworkPolicyAllowlistParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ContainerNetworkPolicyAllowlistParam.TypeValue
        public var allowedDomains: [String]
        public var domainSecrets: [OpenAI.ContainerNetworkPolicyDomainSecretParam]?

        public init(allowedDomains: [String], domainSecrets: [OpenAI.ContainerNetworkPolicyDomainSecretParam]? = nil) {
            self.allowedDomains = allowedDomains
            self.domainSecrets = domainSecrets
            self.type = .allowlist
        }

        private init(type: OpenAI.ContainerNetworkPolicyAllowlistParam.TypeValue, allowedDomains: [String], domainSecrets: [OpenAI.ContainerNetworkPolicyDomainSecretParam]?) {
            self.type = type
            self.allowedDomains = allowedDomains
            self.domainSecrets = domainSecrets
        }
    }
}

extension OpenAI.ContainerNetworkPolicyAllowlistParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ContainerNetworkPolicyAllowlistParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowlist
    }
}
