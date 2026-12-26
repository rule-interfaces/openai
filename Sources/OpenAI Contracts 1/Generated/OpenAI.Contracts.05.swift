public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAIContracts1.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            var activate: OpenAIContracts1.Organization.Certificates.Activate { get }
            var deactivate: OpenAIContracts1.Organization.Certificates.Deactivate { get }
            func list(_ query: OpenAIContracts1.Organization.Certificates.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ListCertificatesResponse
            func create(_ request: OpenAIContracts1.Organization.Certificates.Request.Create) async throws(OpenAI.Failure) -> OpenAI.Certificate
            func get(certificateId: String, _ query: OpenAIContracts1.Organization.Certificates.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.Certificate
            func update(certificateId: String, _ request: OpenAIContracts1.Organization.Certificates.Request.Update) async throws(OpenAI.Failure) -> OpenAI.Certificate
            func delete(certificateId: String) async throws(OpenAI.Failure) -> OpenAI.DeleteCertificateResponse
        }
    }
}

extension OpenAIContracts1.Organization.Certificates: HTTP.Interface {}

extension OpenAIContracts1.Organization.Certificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/certificates"
        HTTP.Query.form(OpenAIContracts1.Organization.Certificates.Request.ListQuery.self)
    }
}

extension OpenAIContracts1.Organization.Certificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/certificates"
        HTTP.Body.json(OpenAIContracts1.Organization.Certificates.Request.Create.self)
    }
}

extension OpenAIContracts1.Organization.Certificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/certificates"
        \.certificateId
        HTTP.Query.form(OpenAIContracts1.Organization.Certificates.Request.GetQuery.self)
    }
}

extension OpenAIContracts1.Organization.Certificates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v1/organization/certificates/activate", "v1/organization/certificates/deactivate")
        "v1/organization/certificates"
        \.certificateId
        HTTP.Body.json(OpenAIContracts1.Organization.Certificates.Request.Update.self)
    }
}

extension OpenAIContracts1.Organization.Certificates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/certificates"
        \.certificateId
    }
}

extension OpenAIContracts1.Organization.Certificates {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Certificates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var order: OpenAIContracts1.Organization.Certificates.Request.ListQuery.Order?

        public init(limit: Int64? = nil, after: String? = nil, order: OpenAIContracts1.Organization.Certificates.Request.ListQuery.Order? = nil) {
            self.limit = limit
            self.after = after
            self.order = order
        }
    }
}

extension OpenAIContracts1.Organization.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var certificate: String
        public var name: String?

        public init(certificate: String, name: String? = nil) {
            self.certificate = certificate
            self.name = name
        }
    }
}

extension OpenAIContracts1.Organization.Certificates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension OpenAIContracts1.Organization.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension OpenAIContracts1.Organization.Certificates.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Certificates.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
