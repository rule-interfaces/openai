public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformFederationRuleDeletedResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.PlatformFederationRuleDeletedResource.Object
        public var id: String
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .organizationWorkloadIdentityFederationRuleDeleted
        }

        private init(object: OpenAI.PlatformFederationRuleDeletedResource.Object, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI.PlatformFederationRuleDeletedResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.PlatformFederationRuleDeletedResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationWorkloadIdentityFederationRuleDeleted = "organization.workload_identity_federation_rule.deleted"
    }
}
