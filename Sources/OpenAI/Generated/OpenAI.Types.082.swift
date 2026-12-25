public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupDeletedResource: Hashable, Sendable, JSON.Coded {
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
    public struct InviteListResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.Invite]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.Invite], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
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
    public struct Invite: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var email: String
        public var role: OpenAI.Invite.Role
        public var status: OpenAI.Invite.Status
        public var createdAt: Int64
        public var projects: [OpenAI.Invite.Projects]
        public var expiresAt: Int64?
        public var acceptedAt: Int64?

        public init(
            object: String,
            id: String,
            email: String,
            role: OpenAI.Invite.Role,
            status: OpenAI.Invite.Status,
            createdAt: Int64,
            projects: [OpenAI.Invite.Projects],
            expiresAt: Int64? = nil,
            acceptedAt: Int64? = nil
        ) {
            self.object = object
            self.id = id
            self.email = email
            self.role = role
            self.status = status
            self.createdAt = createdAt
            self.projects = projects
            self.expiresAt = expiresAt
            self.acceptedAt = acceptedAt
        }
    }
}

extension OpenAI.Invite.Projects {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case member
        case owner
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "member": .member
                case "owner": .owner
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .member: "member"
            case .owner: "owner"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.Invite {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case owner
        case reader
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "owner": .owner
                case "reader": .reader
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .owner: "owner"
            case .reader: "reader"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.Invite {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case accepted
        case expired
        case pending
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "accepted": .accepted
                case "expired": .expired
                case "pending": .pending
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .accepted: "accepted"
            case .expired: "expired"
            case .pending: "pending"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.Invite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var role: OpenAI.Invite.Projects.Role

        public init(id: String, role: OpenAI.Invite.Projects.Role) {
            self.id = id
            self.role = role
        }
    }
}
