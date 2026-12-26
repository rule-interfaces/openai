public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectServiceAccountApiKey: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectServiceAccountApiKey.Object
        public var value: String
        public var name: String
        public var createdAt: Int64
        public var id: String
        public var spendLimit: OpenAI.ApiKeySpendLimitBody?
        public var expiresAt: Int64?

        public init(value: String, name: String, createdAt: Int64, id: String, spendLimit: OpenAI.ApiKeySpendLimitBody? = nil, expiresAt: Int64? = nil) {
            self.value = value
            self.name = name
            self.createdAt = createdAt
            self.id = id
            self.spendLimit = spendLimit
            self.expiresAt = expiresAt
            self.object = .organizationProjectServiceAccountApiKey
        }

        private init(object: OpenAI.ProjectServiceAccountApiKey.Object, value: String, name: String, createdAt: Int64, id: String, spendLimit: OpenAI.ApiKeySpendLimitBody?, expiresAt: Int64?) {
            self.object = object
            self.value = value
            self.name = name
            self.createdAt = createdAt
            self.id = id
            self.spendLimit = spendLimit
            self.expiresAt = expiresAt
        }
    }
}

extension OpenAI.ProjectServiceAccountApiKey.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectServiceAccountApiKey {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationProjectServiceAccountApiKey = "organization.project.service_account.api_key"
    }
}
