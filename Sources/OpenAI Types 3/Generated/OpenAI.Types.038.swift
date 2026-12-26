public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationCertificateActivationResponse: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.OrganizationCertificateActivationResponse.Object
        public var data: [OpenAI.OrganizationCertificate]

        public init(data: [OpenAI.OrganizationCertificate]) {
            self.data = data
            self.object = .organizationCertificateActivation
        }

        private init(object: OpenAI.OrganizationCertificateActivationResponse.Object, data: [OpenAI.OrganizationCertificate]) {
            self.object = object
            self.data = data
        }
    }
}

extension OpenAI.OrganizationCertificateActivationResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationCertificateActivationResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationCertificateActivation = "organization.certificate.activation"
    }
}
