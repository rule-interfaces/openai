public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateWebhookParams: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEmailParams: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var orgOwners: Bool?
        public var projectOwners: Bool?
        public var addresses: [String]?

        public init(enabled: Bool? = nil, orgOwners: Bool? = nil, projectOwners: Bool? = nil, addresses: [String]? = nil) {
            self.enabled = enabled
            self.orgOwners = orgOwners
            self.projectOwners = projectOwners
            self.addresses = addresses
        }
    }
}
