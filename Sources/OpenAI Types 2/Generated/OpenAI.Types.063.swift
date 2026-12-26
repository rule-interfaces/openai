public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationApiKeyExpiryPolicyResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.OrganizationApiKeyExpiryPolicyResource.Object
        public var maxExpirySeconds: Int64?

        public init(maxExpirySeconds: Int64? = nil) {
            self.maxExpirySeconds = maxExpirySeconds
            self.object = .organizationApiKeyExpiryPolicy
        }

        private init(object: OpenAI.OrganizationApiKeyExpiryPolicyResource.Object, maxExpirySeconds: Int64?) {
            self.object = object
            self.maxExpirySeconds = maxExpirySeconds
        }
    }
}

extension OpenAI.OrganizationApiKeyExpiryPolicyResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationApiKeyExpiryPolicyResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationApiKeyExpiryPolicy = "organization.api_key_expiry_policy"
    }
}
