public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectApiKeyOwnerUser: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: String
        public var name: String
        public var createdAt: Int64
        public var role: String

        public init(id: String, email: String, name: String, createdAt: Int64, role: String) {
            self.id = id
            self.email = email
            self.name = name
            self.createdAt = createdAt
            self.role = role
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectApiKeyOwnerServiceAccount: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAt: Int64
        public var role: String

        public init(id: String, name: String, createdAt: Int64, role: String) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.role = role
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationProjectCertificate: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var createdAt: Int64
        public var certificateDetails: OpenAI.OrganizationProjectCertificate.CertificateDetails
        public var active: Bool
        public var name: String?

        public init(object: String, id: String, createdAt: Int64, certificateDetails: OpenAI.OrganizationProjectCertificate.CertificateDetails, active: Bool, name: String? = nil) {
            self.object = object
            self.id = id
            self.createdAt = createdAt
            self.certificateDetails = certificateDetails
            self.active = active
            self.name = name
        }
    }
}

extension OpenAI.OrganizationProjectCertificate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateDetails: Hashable, Sendable, JSON.Coded {
        public var validAt: Int64?
        public var expiresAt: Int64?

        public init(validAt: Int64? = nil, expiresAt: Int64? = nil) {
            self.validAt = validAt
            self.expiresAt = expiresAt
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedToolPermission: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectServiceAccountApiKey: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var value: String
        public var name: String
        public var createdAt: Int64
        public var id: String
        public var spendLimit: OpenAI.ApiKeySpendLimitBody?
        public var expiresAt: Int64?

        public init(object: String, value: String, name: String, createdAt: Int64, id: String, spendLimit: OpenAI.ApiKeySpendLimitBody? = nil, expiresAt: Int64? = nil) {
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
