public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationCertificateDeactivationResponse: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.OrganizationCertificateDeactivationResponse.Object
        public var data: [OpenAI.OrganizationCertificate]

        public init(data: [OpenAI.OrganizationCertificate]) {
            self.data = data
            self.object = .organizationCertificateDeactivation
        }

        private init(object: OpenAI.OrganizationCertificateDeactivationResponse.Object, data: [OpenAI.OrganizationCertificate]) {
            self.object = object
            self.data = data
        }
    }
}

extension OpenAI.OrganizationCertificateDeactivationResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationCertificateDeactivationResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationCertificateDeactivation = "organization.certificate.deactivation"
    }
}
