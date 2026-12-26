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

extension OpenAIContracts1.Organization.Certificates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activate: Activate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts1.Organization.Certificates.Activate.Request.Create) async throws(OpenAI.Failure) -> OpenAI.OrganizationCertificateActivationResponse
        }
    }
}

extension OpenAIContracts1.Organization.Certificates.Activate: HTTP.Interface {}

extension OpenAIContracts1.Organization.Certificates.Activate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/certificates/activate"
        HTTP.Body.json(OpenAIContracts1.Organization.Certificates.Activate.Request.Create.self)
    }
}

extension OpenAIContracts1.Organization.Certificates.Activate {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Certificates.Activate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var certificateIds: [String]

        public init(certificateIds: [String]) {
            self.certificateIds = certificateIds
        }
    }
}
