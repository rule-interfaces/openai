public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAIContracts1.Organization.Projects.Certificates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activate: Activate.Interface, Sendable {
        public protocol Interface {
            func create(
                projectId: String,
                _ request: OpenAIContracts1.Organization.Projects.Certificates.Activate.Request.Create
            ) async throws(OpenAI.Failure) -> OpenAI.OrganizationProjectCertificateActivationResponse
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Certificates.Activate: HTTP.Interface {}

extension OpenAIContracts1.Organization.Projects.Certificates.Activate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "certificates/activate"
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.Certificates.Activate.Request.Create.self)
    }
}

extension OpenAIContracts1.Organization.Projects.Certificates.Activate {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Projects.Certificates.Activate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var certificateIds: [String]

        public init(certificateIds: [String]) {
            self.certificateIds = certificateIds
        }
    }
}
