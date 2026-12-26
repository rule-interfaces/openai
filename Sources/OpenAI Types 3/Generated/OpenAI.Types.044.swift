public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationProjectCertificateActivationResponse: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.OrganizationProjectCertificateActivationResponse.Object
        public var data: [OpenAI.OrganizationProjectCertificate]

        public init(data: [OpenAI.OrganizationProjectCertificate]) {
            self.data = data
            self.object = .organizationProjectCertificateActivation
        }

        private init(object: OpenAI.OrganizationProjectCertificateActivationResponse.Object, data: [OpenAI.OrganizationProjectCertificate]) {
            self.object = object
            self.data = data
        }
    }
}

extension OpenAI.OrganizationProjectCertificateActivationResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationProjectCertificateActivationResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationProjectCertificateActivation = "organization.project.certificate.activation"
    }
}
