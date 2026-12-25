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
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var roles: OpenAI.API.Organization.Groups.Roles { get }
            var users: OpenAI.API.Organization.Groups.Users { get }
            func list(_ query: OpenAI.API.Organization.Groups.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.GroupListResource
            func create(_ request: OpenAI.API.Organization.Groups.Request.Create) async throws(OpenAI.Failure) -> OpenAI.GroupResponse
            func get(groupId: String) async throws(OpenAI.Failure) -> OpenAI.GroupResponse
            func update(groupId: String, _ request: OpenAI.API.Organization.Groups.Request.Update) async throws(OpenAI.Failure) -> OpenAI.GroupResourceWithSuccess
            func delete(groupId: String) async throws(OpenAI.Failure) -> OpenAI.GroupDeletedResource
        }
    }
}

extension OpenAI.API.Organization.Groups: HTTP.Interface {}

extension OpenAI.API.Organization.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/groups"
        HTTP.Query.form(OpenAI.API.Organization.Groups.Request.ListQuery.self)
    }
}

extension OpenAI.API.Organization.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/groups"
        HTTP.Body.json(OpenAI.API.Organization.Groups.Request.Create.self)
    }
}

extension OpenAI.API.Organization.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/groups"
        \.groupId
    }
}

extension OpenAI.API.Organization.Groups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/groups"
        \.groupId
        HTTP.Body.json(OpenAI.API.Organization.Groups.Request.Update.self)
    }
}

extension OpenAI.API.Organization.Groups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/groups"
        \.groupId
    }
}

extension OpenAI.API.Organization.Groups {
    public enum Request {}
}

extension OpenAI.API.Organization.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var order: OpenAI.API.Organization.Groups.Request.ListQuery.Order?

        public init(limit: Int64? = nil, after: String? = nil, order: OpenAI.API.Organization.Groups.Request.ListQuery.Order? = nil) {
            self.limit = limit
            self.after = after
            self.order = order
        }
    }
}

extension OpenAI.API.Organization.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension OpenAI.API.Organization.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension OpenAI.API.Organization.Groups.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
