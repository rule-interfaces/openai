public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateProjectKeySpendLimitParams: Hashable, Sendable, JSON.Coded {
        public var thresholdAmount: Int64
        public var currency: String
        public var interval: String

        public init(thresholdAmount: Int64, currency: String, interval: String) {
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectApiKeyDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var deleted: Bool

        public init(object: String, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationProjectCertificateActivationResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.OrganizationProjectCertificate]

        public init(object: String, data: [OpenAI.OrganizationProjectCertificate]) {
            self.object = object
            self.data = data
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationProjectCertificateDeactivationResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.OrganizationProjectCertificate]

        public init(object: String, data: [OpenAI.OrganizationProjectCertificate]) {
            self.object = object
            self.data = data
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectCertificatesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenAI.OrganizationProjectCertificate]
        public var hasMore: Bool
        public var object: String
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenAI.OrganizationProjectCertificate], hasMore: Bool, object: String, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectDataRetention: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var type: OpenAI.ProjectDataRetention.TypeValue

        public init(object: String, type: OpenAI.ProjectDataRetention.TypeValue) {
            self.object = object
            self.type = type
        }
    }
}

extension OpenAI.ProjectDataRetention {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case organizationDefault
        case none
        case zeroDataRetention
        case modifiedAbuseMonitoring
        case enhancedZeroDataRetention
        case enhancedModifiedAbuseMonitoring
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "organization_default": .organizationDefault
                case "none": .none
                case "zero_data_retention": .zeroDataRetention
                case "modified_abuse_monitoring": .modifiedAbuseMonitoring
                case "enhanced_zero_data_retention": .enhancedZeroDataRetention
                case "enhanced_modified_abuse_monitoring": .enhancedModifiedAbuseMonitoring
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .organizationDefault: "organization_default"
            case .none: "none"
            case .zeroDataRetention: "zero_data_retention"
            case .modifiedAbuseMonitoring: "modified_abuse_monitoring"
            case .enhancedZeroDataRetention: "enhanced_zero_data_retention"
            case .enhancedModifiedAbuseMonitoring: "enhanced_modified_abuse_monitoring"
            case .other(let value): value
            }
        }
    }
}
