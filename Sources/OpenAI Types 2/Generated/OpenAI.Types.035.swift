public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectServiceAccount: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectServiceAccount.Object
        public var id: String
        public var name: String
        public var role: OpenAI.ProjectServiceAccount.Role
        public var createdAt: Int64

        public init(id: String, name: String, role: OpenAI.ProjectServiceAccount.Role, createdAt: Int64) {
            self.id = id
            self.name = name
            self.role = role
            self.createdAt = createdAt
            self.object = .organizationProjectServiceAccount
        }

        private init(object: OpenAI.ProjectServiceAccount.Object, id: String, name: String, role: OpenAI.ProjectServiceAccount.Role, createdAt: Int64) {
            self.object = object
            self.id = id
            self.name = name
            self.role = role
            self.createdAt = createdAt
        }
    }
}

extension OpenAI.ProjectServiceAccount.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectServiceAccount.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owner": .owner
            case "member": .member
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "owner"
        case .member: "member"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension OpenAI.ProjectServiceAccount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationProjectServiceAccount = "organization.project.service_account"
    }
}

extension OpenAI.ProjectServiceAccount {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case member
        case none
        case other(String)
    }
}
