public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Organization.Projects.Certificates {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activate: Activate.Interface, Sendable {
        public protocol Interface {
            func create(
                projectId: String,
                _ request: OpenAI.API.Organization.Projects.Certificates.Activate.Request.Create
            ) async throws(OpenAI.Failure) -> OpenAI.OrganizationProjectCertificateActivationResponse
        }
    }
}

extension OpenAI.API.Organization.Projects.Certificates.Activate: HTTP.Interface {}

extension OpenAI.API.Organization.Projects.Certificates.Activate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "certificates/activate"
        HTTP.Body.json(OpenAI.API.Organization.Projects.Certificates.Activate.Request.Create.self)
    }
}

extension OpenAI.API.Organization.Projects.Certificates.Activate {
    public enum Request {}
}

extension OpenAI.API.Organization.Projects.Certificates.Activate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var certificateIds: [String]

        public init(certificateIds: [String]) {
            self.certificateIds = certificateIds
        }
    }
}
