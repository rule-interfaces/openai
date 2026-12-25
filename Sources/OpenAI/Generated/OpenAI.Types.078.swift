public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAuditLogsResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.AuditLog]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.AuditLog], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationCertificateActivationResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.OrganizationCertificate]

        public init(object: String, data: [OpenAI.OrganizationCertificate]) {
            self.object = object
            self.data = data
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationCertificateDeactivationResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.OrganizationCertificate]

        public init(object: String, data: [OpenAI.OrganizationCertificate]) {
            self.object = object
            self.data = data
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCertificatesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenAI.OrganizationCertificate]
        public var hasMore: Bool
        public var object: String
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenAI.OrganizationCertificate], hasMore: Bool, object: String, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Certificate: Hashable, Sendable, JSON.Coded {
        public var object: OpenAI.Certificate.Object
        public var id: String
        public var createdAt: Int64
        public var certificateDetails: OpenAI.Certificate.CertificateDetails
        public var name: String?
        public var active: Bool?

        public init(object: OpenAI.Certificate.Object, id: String, createdAt: Int64, certificateDetails: OpenAI.Certificate.CertificateDetails, name: String? = nil, active: Bool? = nil) {
            self.object = object
            self.id = id
            self.createdAt = createdAt
            self.certificateDetails = certificateDetails
            self.name = name
            self.active = active
        }
    }
}

extension OpenAI.Certificate {
    public enum Object: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case certificate
        case organizationCertificate
        case organizationProjectCertificate
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "certificate": .certificate
                case "organization.certificate": .organizationCertificate
                case "organization.project.certificate": .organizationProjectCertificate
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .certificate: "certificate"
            case .organizationCertificate: "organization.certificate"
            case .organizationProjectCertificate: "organization.project.certificate"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.Certificate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateDetails: Hashable, Sendable, JSON.Coded {
        public var validAt: Int64?
        public var expiresAt: Int64?
        public var content: String?

        public init(validAt: Int64? = nil, expiresAt: Int64? = nil, content: String? = nil) {
            self.validAt = validAt
            self.expiresAt = expiresAt
            self.content = content
        }
    }
}
