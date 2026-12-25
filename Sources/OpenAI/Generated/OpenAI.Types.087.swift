public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectServiceAccountListResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.ProjectServiceAccount]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.ProjectServiceAccount], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSpendLimitParams: Hashable, Sendable, JSON.Coded {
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
    public struct ProjectServiceAccountCreateResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var name: String
        public var role: OpenAI.ProjectServiceAccountCreateResponse.Role
        public var createdAt: Int64
        public var apiKey: OpenAI.ProjectServiceAccountApiKey?

        public init(object: String, id: String, name: String, role: OpenAI.ProjectServiceAccountCreateResponse.Role, createdAt: Int64, apiKey: OpenAI.ProjectServiceAccountApiKey? = nil) {
            self.object = object
            self.id = id
            self.name = name
            self.role = role
            self.createdAt = createdAt
            self.apiKey = apiKey
        }
    }
}

extension OpenAI.ProjectServiceAccountCreateResponse {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case member
        case none
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "member": .member
                case "none": .none
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .member: "member"
            case .none: "none"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectServiceAccount: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var name: String
        public var role: OpenAI.ProjectServiceAccount.Role
        public var createdAt: Int64

        public init(object: String, id: String, name: String, role: OpenAI.ProjectServiceAccount.Role, createdAt: Int64) {
            self.object = object
            self.id = id
            self.name = name
            self.role = role
            self.createdAt = createdAt
        }
    }
}

extension OpenAI.ProjectServiceAccount {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case owner
        case member
        case none
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "owner": .owner
                case "member": .member
                case "none": .none
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .owner: "owner"
            case .member: "member"
            case .none: "none"
            case .other(let value): value
            }
        }
    }
}
