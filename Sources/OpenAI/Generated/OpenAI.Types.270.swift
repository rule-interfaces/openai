public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationCertificate: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var createdAt: Int64
        public var certificateDetails: OpenAI.OrganizationCertificate.CertificateDetails
        public var active: Bool
        public var name: String?

        public init(object: String, id: String, createdAt: Int64, certificateDetails: OpenAI.OrganizationCertificate.CertificateDetails, active: Bool, name: String? = nil) {
            self.object = object
            self.id = id
            self.createdAt = createdAt
            self.certificateDetails = certificateDetails
            self.active = active
            self.name = name
        }
    }
}

extension OpenAI.OrganizationCertificate {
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
    public struct PublicOrganizationCostBucketModel: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var startTime: Int64
        public var endTime: Int64
        public var results: [OpenAI.PublicOrganizationCostResultModel]

        public init(object: String, startTime: Int64, endTime: Int64, results: [OpenAI.PublicOrganizationCostResultModel]) {
            self.object = object
            self.startTime = startTime
            self.endTime = endTime
            self.results = results
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var name: String
        public var createdAt: Int64
        public var scimManaged: Bool

        public init(object: String, id: String, name: String, createdAt: Int64, scimManaged: Bool) {
            self.object = object
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.scimManaged = scimManaged
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupUser: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var email: String?

        public init(id: String, name: String, email: String? = nil) {
            self.id = id
            self.name = name
            self.email = email
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeySpendLimitBody: Hashable, Sendable, JSON.Coded {
        public var thresholdAmount: Int64
        public var currency: String
        public var interval: String
        public var enforcement: OpenAI.ApiKeySpendLimitEnforcementBody

        public init(thresholdAmount: Int64, currency: String, interval: String, enforcement: OpenAI.ApiKeySpendLimitEnforcementBody) {
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
            self.enforcement = enforcement
        }
    }
}
