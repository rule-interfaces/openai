public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Organization {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAI.API.Organization.Invites.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.InviteListResponse
            func create(_ request: OpenAI.API.Organization.Invites.Request.Create) async throws(OpenAI.Failure) -> OpenAI.Invite
            func get(inviteId: String) async throws(OpenAI.Failure) -> OpenAI.Invite
            func delete(inviteId: String) async throws(OpenAI.Failure) -> OpenAI.InviteDeleteResponse
        }
    }
}

extension OpenAI.API.Organization.Invites: HTTP.Interface {}

extension OpenAI.API.Organization.Invites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/invites"
        HTTP.Query.form(OpenAI.API.Organization.Invites.Request.ListQuery.self)
    }
}

extension OpenAI.API.Organization.Invites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/invites"
        HTTP.Body.json(OpenAI.API.Organization.Invites.Request.Create.self)
    }
}

extension OpenAI.API.Organization.Invites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/invites"
        \.inviteId
    }
}

extension OpenAI.API.Organization.Invites.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/invites"
        \.inviteId
    }
}

extension OpenAI.API.Organization.Invites {
    public enum Request {}
}

extension OpenAI.API.Organization.Invites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?

        public init(limit: Int64? = nil, after: String? = nil) {
            self.limit = limit
            self.after = after
        }
    }
}

extension OpenAI.API.Organization.Invites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var role: OpenAI.API.Organization.Invites.Request.Create.Role
        public var projects: [OpenAI.API.Organization.Invites.Request.Create.Projects]?

        public init(email: String, role: OpenAI.API.Organization.Invites.Request.Create.Role, projects: [OpenAI.API.Organization.Invites.Request.Create.Projects]? = nil) {
            self.email = email
            self.role = role
            self.projects = projects
        }
    }
}

extension OpenAI.API.Organization.Invites.Request.Create.Projects {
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

extension OpenAI.API.Organization.Invites.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case reader
        case owner
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "reader": .reader
                case "owner": .owner
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .reader: "reader"
            case .owner: "owner"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Organization.Invites.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var role: OpenAI.API.Organization.Invites.Request.Create.Projects.Role

        public init(id: String, role: OpenAI.API.Organization.Invites.Request.Create.Projects.Role) {
            self.id = id
            self.role = role
        }
    }
}
