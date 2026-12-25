public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateProjectAccessProgramsParam: Hashable, Sendable, JSON.Coded {
        public var cyber: OpenAI.UpdateProjectAccessProgramsParam.Cyber?

        public init(cyber: OpenAI.UpdateProjectAccessProgramsParam.Cyber? = nil) {
            self.cyber = cyber
        }
    }
}

extension OpenAI.UpdateProjectAccessProgramsParam {
    public enum Cyber: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case standard
        case daybreakBlue
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "standard": .standard
                case "daybreak_blue": .daybreakBlue
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .standard: "standard"
            case .daybreakBlue: "daybreak_blue"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicRoleListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.Role]
        public var hasMore: Bool
        public var next: String?

        public init(object: String, data: [OpenAI.Role], hasMore: Bool, next: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Role: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var name: String
        public var permissions: [String]
        public var resourceType: String
        public var predefinedRole: Bool
        public var description: String?

        public init(object: String, id: String, name: String, permissions: [String], resourceType: String, predefinedRole: Bool, description: String? = nil) {
            self.object = object
            self.id = id
            self.name = name
            self.permissions = permissions
            self.resourceType = resourceType
            self.predefinedRole = predefinedRole
            self.description = description
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleDeletedResource: Hashable, Sendable, JSON.Coded {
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
    public struct OrganizationSpendAlertListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.OrganizationSpendAlert]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.OrganizationSpendAlert], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}
