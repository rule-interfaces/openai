public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationCertificate: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.OrganizationCertificate.Object
        public var id: String
        public var createdAt: Int64
        public var certificateDetails: OpenAI.OrganizationCertificate.CertificateDetails
        public var active: Bool
        public var name: String?

        public init(id: String, createdAt: Int64, certificateDetails: OpenAI.OrganizationCertificate.CertificateDetails, active: Bool, name: String? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.certificateDetails = certificateDetails
            self.active = active
            self.name = name
            self.object = .organizationCertificate
        }

        private init(object: OpenAI.OrganizationCertificate.Object, id: String, createdAt: Int64, certificateDetails: OpenAI.OrganizationCertificate.CertificateDetails, active: Bool, name: String?) {
            self.object = object
            self.id = id
            self.createdAt = createdAt
            self.certificateDetails = certificateDetails
            self.active = active
            self.name = name
        }
    }
}

extension OpenAI.OrganizationCertificate.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationCertificate {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationCertificate = "organization.certificate"
    }
}

extension OpenAI.OrganizationCertificate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateDetails: Hashable, Sendable, JSON.Coded {
        public var validAt: Int64?
        public var expiresAt: Int64?

        public init(validAt: Int64? = nil, expiresAt: Int64? = nil) {
            self.validAt = validAt
            self.expiresAt = expiresAt
        }
    }
}
