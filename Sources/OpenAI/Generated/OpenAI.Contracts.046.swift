public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Organization.Certificates {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Organization.Certificates.Deactivate.Request.Create) async throws(OpenAI.Failure) -> OpenAI.OrganizationCertificateDeactivationResponse
        }
    }
}

extension OpenAI.API.Organization.Certificates.Deactivate: HTTP.Interface {}

extension OpenAI.API.Organization.Certificates.Deactivate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/certificates/deactivate"
        HTTP.Body.json(OpenAI.API.Organization.Certificates.Deactivate.Request.Create.self)
    }
}

extension OpenAI.API.Organization.Certificates.Deactivate {
    public enum Request {}
}

extension OpenAI.API.Organization.Certificates.Deactivate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var certificateIds: [String]

        public init(certificateIds: [String]) {
            self.certificateIds = certificateIds
        }
    }
}
