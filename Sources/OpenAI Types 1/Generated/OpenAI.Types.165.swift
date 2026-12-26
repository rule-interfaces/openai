public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailParams: Hashable, Sendable, JSON.Coded {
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
