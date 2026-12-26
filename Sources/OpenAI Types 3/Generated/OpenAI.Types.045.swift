public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationProjectCertificateDeactivationResponse: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.OrganizationProjectCertificateDeactivationResponse.Object
        public var data: [OpenAI.OrganizationProjectCertificate]

        public init(data: [OpenAI.OrganizationProjectCertificate]) {
            self.data = data
            self.object = .organizationProjectCertificateDeactivation
        }

        private init(object: OpenAI.OrganizationProjectCertificateDeactivationResponse.Object, data: [OpenAI.OrganizationProjectCertificate]) {
            self.object = object
            self.data = data
        }
    }
}

extension OpenAI.OrganizationProjectCertificateDeactivationResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationProjectCertificateDeactivationResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationProjectCertificateDeactivation = "organization.project.certificate.deactivation"
    }
}
