public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.Organization.Projects {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            var activate: OpenAI.API.Organization.Projects.Certificates.Activate { get }
            var deactivate: OpenAI.API.Organization.Projects.Certificates.Deactivate { get }
            func list(projectId: String, _ query: OpenAI.API.Organization.Projects.Certificates.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ListProjectCertificatesResponse
        }
    }
}

extension OpenAI.API.Organization.Projects.Certificates: HTTP.Interface {}

extension OpenAI.API.Organization.Projects.Certificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "certificates"
        HTTP.Query.form(OpenAI.API.Organization.Projects.Certificates.Request.ListQuery.self)
    }
}

extension OpenAI.API.Organization.Projects.Certificates {
    public enum Request {}
}

extension OpenAI.API.Organization.Projects.Certificates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var order: OpenAI.API.Organization.Projects.Certificates.Request.ListQuery.Order?

        public init(limit: Int64? = nil, after: String? = nil, order: OpenAI.API.Organization.Projects.Certificates.Request.ListQuery.Order? = nil) {
            self.limit = limit
            self.after = after
            self.order = order
        }
    }
}

extension OpenAI.API.Organization.Projects.Certificates.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
