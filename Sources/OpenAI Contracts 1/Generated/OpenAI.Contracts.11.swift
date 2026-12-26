public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAIContracts1.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAIContracts1.Organization.Invites.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.InviteListResponse
            func create(_ request: OpenAIContracts1.Organization.Invites.Request.Create) async throws(OpenAI.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OpenAI.Invite>
            func get(inviteId: String) async throws(OpenAI.Failure) -> OpenAI.Invite
            func delete(inviteId: String) async throws(OpenAI.Failure) -> OpenAI.InviteDeleteResponse
        }
    }
}

extension OpenAIContracts1.Organization.Invites: HTTP.Interface {}

extension OpenAIContracts1.Organization.Invites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/invites"
        HTTP.Query.form(OpenAIContracts1.Organization.Invites.Request.ListQuery.self)
    }
}

extension OpenAIContracts1.Organization.Invites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/invites"
        HTTP.Body.json(OpenAIContracts1.Organization.Invites.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<OpenAI.Invite.Codec>>, OpenAI.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(OpenAI.Invite.coder)), or: OpenAI.Failure.refusal)
    }
}

extension OpenAIContracts1.Organization.Invites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/invites"
        \.inviteId
    }
}

extension OpenAIContracts1.Organization.Invites.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/invites"
        \.inviteId
    }
}

extension OpenAIContracts1.Organization.Invites {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Invites.Request {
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

extension OpenAIContracts1.Organization.Invites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var role: OpenAIContracts1.Organization.Invites.Request.Create.Role
        public var projects: [OpenAIContracts1.Organization.Invites.Request.Create.Projects]?

        public init(email: String, role: OpenAIContracts1.Organization.Invites.Request.Create.Role, projects: [OpenAIContracts1.Organization.Invites.Request.Create.Projects]? = nil) {
            self.email = email
            self.role = role
            self.projects = projects
        }
    }
}

extension OpenAIContracts1.Organization.Invites.Request.Create.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "reader": .reader
            case "owner": .owner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reader: "reader"
        case .owner: "owner"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts1.Organization.Invites.Request.Create.Projects.Role {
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

extension OpenAIContracts1.Organization.Invites.Request.Create.Projects {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case owner
        case other(String)
    }
}

extension OpenAIContracts1.Organization.Invites.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reader
        case owner
        case other(String)
    }
}

extension OpenAIContracts1.Organization.Invites.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Projects: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var role: OpenAIContracts1.Organization.Invites.Request.Create.Projects.Role

        public init(id: String, role: OpenAIContracts1.Organization.Invites.Request.Create.Projects.Role) {
            self.id = id
            self.role = role
        }
    }
}
