public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Webhook: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var orgOwners: Bool
        public var projectOwners: Bool
        public var addresses: [String]

        public init(enabled: Bool, orgOwners: Bool, projectOwners: Bool, addresses: [String]) {
            self.enabled = enabled
            self.orgOwners = orgOwners
            self.projectOwners = projectOwners
            self.addresses = addresses
        }
    }
}
