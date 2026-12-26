public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaContainerNetworkPolicyDomainSecretParam: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var name: String
        public var value: String

        public init(domain: String, name: String, value: String) {
            self.domain = domain
            self.name = name
            self.value = value
        }
    }
}
