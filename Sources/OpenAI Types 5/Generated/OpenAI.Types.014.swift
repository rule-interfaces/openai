public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectServiceAccountCreateResponse: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectServiceAccountCreateResponse.Object
        public var id: String
        public var name: String
        public var role: OpenAI.ProjectServiceAccountCreateResponse.Role
        public var createdAt: Int64
        public var apiKey: OpenAI.ProjectServiceAccountApiKey?

        public init(id: String, name: String, role: OpenAI.ProjectServiceAccountCreateResponse.Role, createdAt: Int64, apiKey: OpenAI.ProjectServiceAccountApiKey? = nil) {
            self.id = id
            self.name = name
            self.role = role
            self.createdAt = createdAt
            self.apiKey = apiKey
            self.object = .organizationProjectServiceAccount
        }

        private init(
            object: OpenAI.ProjectServiceAccountCreateResponse.Object,
            id: String,
            name: String,
            role: OpenAI.ProjectServiceAccountCreateResponse.Role,
            createdAt: Int64,
            apiKey: OpenAI.ProjectServiceAccountApiKey?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.role = role
            self.createdAt = createdAt
            self.apiKey = apiKey
        }
    }
}

extension OpenAI.ProjectServiceAccountCreateResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectServiceAccountCreateResponse.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "member": .member
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .member: "member"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension OpenAI.ProjectServiceAccountCreateResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationProjectServiceAccount = "organization.project.service_account"
    }
}

extension OpenAI.ProjectServiceAccountCreateResponse {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case none
        case other(String)
    }
}
