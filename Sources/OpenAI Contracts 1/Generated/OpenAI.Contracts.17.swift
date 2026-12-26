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
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAIContracts1.Organization.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: OpenAIContracts1.Organization.Projects.Groups.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectGroupListResource
            func create(projectId: String, _ request: OpenAIContracts1.Organization.Projects.Groups.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ProjectGroup
            func get(projectId: String, groupId: String, _ query: OpenAIContracts1.Organization.Projects.Groups.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectGroup
            func delete(projectId: String, groupId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectGroupDeletedResource
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Groups: HTTP.Interface {}

extension OpenAIContracts1.Organization.Projects.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "groups"
        HTTP.Query.form(OpenAIContracts1.Organization.Projects.Groups.Request.ListQuery.self)
    }
}

extension OpenAIContracts1.Organization.Projects.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "groups"
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.Groups.Request.Create.self)
    }
}

extension OpenAIContracts1.Organization.Projects.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "groups"
        \.groupId
        HTTP.Query.form(OpenAIContracts1.Organization.Projects.Groups.Request.GetQuery.self)
    }
}

extension OpenAIContracts1.Organization.Projects.Groups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/projects"
        \.projectId
        "groups"
        \.groupId
    }
}

extension OpenAIContracts1.Organization.Projects.Groups {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Projects.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var order: OpenAIContracts1.Organization.Projects.Groups.Request.ListQuery.Order?

        public init(limit: Int64? = nil, after: String? = nil, order: OpenAIContracts1.Organization.Projects.Groups.Request.ListQuery.Order? = nil) {
            self.limit = limit
            self.after = after
            self.order = order
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Groups.Request {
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

extension OpenAIContracts1.Organization.Projects.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var groupType: OpenAIContracts1.Organization.Projects.Groups.Request.GetQuery.GroupType?

        public init(groupType: OpenAIContracts1.Organization.Projects.Groups.Request.GetQuery.GroupType? = nil) {
            self.groupType = groupType
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Groups.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Projects.Groups.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts1.Organization.Projects.Groups.Request.GetQuery.GroupType {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Projects.Groups.Request.GetQuery {
    public enum GroupType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case group
        case tenantGroup = "tenant_group"
    }
}
