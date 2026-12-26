public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAIContracts1.Organization.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            var activate: OpenAIContracts1.Organization.Projects.Certificates.Activate { get }
            var deactivate: OpenAIContracts1.Organization.Projects.Certificates.Deactivate { get }
            func list(projectId: String, _ query: OpenAIContracts1.Organization.Projects.Certificates.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ListProjectCertificatesResponse
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Certificates: HTTP.Interface {}

extension OpenAIContracts1.Organization.Projects.Certificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "certificates"
        HTTP.Query.form(OpenAIContracts1.Organization.Projects.Certificates.Request.ListQuery.self)
    }
}

extension OpenAIContracts1.Organization.Projects.Certificates {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Projects.Certificates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var order: OpenAIContracts1.Organization.Projects.Certificates.Request.ListQuery.Order?

        public init(limit: Int64? = nil, after: String? = nil, order: OpenAIContracts1.Organization.Projects.Certificates.Request.ListQuery.Order? = nil) {
            self.limit = limit
            self.after = after
            self.order = order
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Certificates.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Projects.Certificates.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
