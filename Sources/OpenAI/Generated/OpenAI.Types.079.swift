public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCertificateResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String

        public init(object: String, id: String) {
            self.object = object
            self.id = id
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicOrganizationCostsResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.PublicOrganizationCostBucketModel]
        public var hasMore: Bool
        public var nextPage: String?

        public init(object: String, data: [OpenAI.PublicOrganizationCostBucketModel], hasMore: Bool, nextPage: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.nextPage = nextPage
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDataRetention: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var type: OpenAI.OrganizationDataRetention.TypeValue

        public init(object: String, type: OpenAI.OrganizationDataRetention.TypeValue) {
            self.object = object
            self.type = type
        }
    }
}

extension OpenAI.OrganizationDataRetention {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case zeroDataRetention
        case modifiedAbuseMonitoring
        case enhancedZeroDataRetention
        case enhancedModifiedAbuseMonitoring
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "zero_data_retention": .zeroDataRetention
                case "modified_abuse_monitoring": .modifiedAbuseMonitoring
                case "enhanced_zero_data_retention": .enhancedZeroDataRetention
                case "enhanced_modified_abuse_monitoring": .enhancedModifiedAbuseMonitoring
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .zeroDataRetention: "zero_data_retention"
            case .modifiedAbuseMonitoring: "modified_abuse_monitoring"
            case .enhancedZeroDataRetention: "enhanced_zero_data_retention"
            case .enhancedModifiedAbuseMonitoring: "enhanced_modified_abuse_monitoring"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.AssignedRoleDetails]
        public var hasMore: Bool
        public var next: String?

        public init(object: String, data: [OpenAI.AssignedRoleDetails], hasMore: Bool, next: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupRoleAssignment: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var group: OpenAI.Group
        public var role: OpenAI.Role

        public init(object: String, group: OpenAI.Group, role: OpenAI.Role) {
            self.object = object
            self.group = group
            self.role = role
        }
    }
}
