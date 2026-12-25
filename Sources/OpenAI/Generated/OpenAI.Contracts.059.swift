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

extension OpenAI.API.Organization.Projects {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: OpenAI.API.Organization.Projects.Groups.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectGroupListResource
            func create(projectId: String, _ request: OpenAI.API.Organization.Projects.Groups.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ProjectGroup
            func get(projectId: String, groupId: String, _ query: OpenAI.API.Organization.Projects.Groups.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectGroup
            func delete(projectId: String, groupId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectGroupDeletedResource
        }
    }
}

extension OpenAI.API.Organization.Projects.Groups: HTTP.Interface {}

extension OpenAI.API.Organization.Projects.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "groups"
        HTTP.Query.form(OpenAI.API.Organization.Projects.Groups.Request.ListQuery.self)
    }
}

extension OpenAI.API.Organization.Projects.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "groups"
        HTTP.Body.json(OpenAI.API.Organization.Projects.Groups.Request.Create.self)
    }
}

extension OpenAI.API.Organization.Projects.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "groups"
        \.groupId
        HTTP.Query.form(OpenAI.API.Organization.Projects.Groups.Request.GetQuery.self)
    }
}

extension OpenAI.API.Organization.Projects.Groups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/projects"
        \.projectId
        "groups"
        \.groupId
    }
}

extension OpenAI.API.Organization.Projects.Groups {
    public enum Request {}
}

extension OpenAI.API.Organization.Projects.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var order: OpenAI.API.Organization.Projects.Groups.Request.ListQuery.Order?

        public init(limit: Int64? = nil, after: String? = nil, order: OpenAI.API.Organization.Projects.Groups.Request.ListQuery.Order? = nil) {
            self.limit = limit
            self.after = after
            self.order = order
        }
    }
}

extension OpenAI.API.Organization.Projects.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var groupId: String
        public var role: String

        public init(groupId: String, role: String) {
            self.groupId = groupId
            self.role = role
        }
    }
}

extension OpenAI.API.Organization.Projects.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var groupType: OpenAI.API.Organization.Projects.Groups.Request.GetQuery.GroupType?

        public init(groupType: OpenAI.API.Organization.Projects.Groups.Request.GetQuery.GroupType? = nil) {
            self.groupType = groupType
        }
    }
}

extension OpenAI.API.Organization.Projects.Groups.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Organization.Projects.Groups.Request.GetQuery {
    public enum GroupType: String, Hashable, Sendable, Form.Coded {
        case group
        case tenantGroup = "tenant_group"
    }
}
