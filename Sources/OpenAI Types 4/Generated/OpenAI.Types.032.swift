public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectApiKeyExpiryPolicyResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectApiKeyExpiryPolicyResource.Object
        public var maxExpirySeconds: Int64?
        public var effectiveMaxExpirySeconds: OpenAI.EffectiveApiKeyExpiryLimit?

        public init(maxExpirySeconds: Int64? = nil, effectiveMaxExpirySeconds: OpenAI.EffectiveApiKeyExpiryLimit? = nil) {
            self.maxExpirySeconds = maxExpirySeconds
            self.effectiveMaxExpirySeconds = effectiveMaxExpirySeconds
            self.object = .projectApiKeyExpiryPolicy
        }

        private init(object: OpenAI.ProjectApiKeyExpiryPolicyResource.Object, maxExpirySeconds: Int64?, effectiveMaxExpirySeconds: OpenAI.EffectiveApiKeyExpiryLimit?) {
            self.object = object
            self.maxExpirySeconds = maxExpirySeconds
            self.effectiveMaxExpirySeconds = effectiveMaxExpirySeconds
        }
    }
}

extension OpenAI.ProjectApiKeyExpiryPolicyResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectApiKeyExpiryPolicyResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectApiKeyExpiryPolicy = "project.api_key_expiry_policy"
    }
}
