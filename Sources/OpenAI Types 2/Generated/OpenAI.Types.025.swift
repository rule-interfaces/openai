public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invite: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.Invite.Object
        public var id: String
        public var email: String
        public var role: OpenAI.Invite.Role
        public var status: OpenAI.Invite.Status
        public var createdAt: Int64
        public var projects: [OpenAI.Invite.Projects]
        public var expiresAt: Int64?
        public var acceptedAt: Int64?

        public init(
            id: String,
            email: String,
            role: OpenAI.Invite.Role,
            status: OpenAI.Invite.Status,
            createdAt: Int64,
            projects: [OpenAI.Invite.Projects],
            expiresAt: Int64? = nil,
            acceptedAt: Int64? = nil
        ) {
            self.id = id
            self.email = email
            self.role = role
            self.status = status
            self.createdAt = createdAt
            self.projects = projects
            self.expiresAt = expiresAt
            self.acceptedAt = acceptedAt
            self.object = .organizationInvite
        }

        private init(
            object: OpenAI.Invite.Object,
            id: String,
            email: String,
            role: OpenAI.Invite.Role,
            status: OpenAI.Invite.Status,
            createdAt: Int64,
            projects: [OpenAI.Invite.Projects],
            expiresAt: Int64?,
            acceptedAt: Int64?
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

extension OpenAI.Invite.Object {
    public var description: String { rawValue }
}

extension OpenAI.Invite.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owner": .owner
            case "reader": .reader
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "owner"
        case .reader: "reader"
        case .other(let value): value
        }
    }
}

extension OpenAI.Invite.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accepted": .accepted
            case "expired": .expired
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "accepted"
        case .expired: "expired"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension OpenAI.Invite.Projects.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "member": .member
            case "owner": .owner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .member: "member"
        case .owner: "owner"
        case .other(let value): value
        }
    }
}

extension OpenAI.Invite.Projects {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case owner
        case other(String)
    }
}

extension OpenAI.Invite {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationInvite = "organization.invite"
    }
}

extension OpenAI.Invite {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case reader
        case other(String)
    }
}

extension OpenAI.Invite {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case expired
        case pending
        case other(String)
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
