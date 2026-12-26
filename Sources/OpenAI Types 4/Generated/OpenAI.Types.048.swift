public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformProvider: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.PlatformProvider.Object
        public var id: String
        public let type: OpenAI.PlatformProvider.TypeValue
        public var name: String
        public var issuer: String
        public var audience: String
        public var verification: OpenAI.PlatformProvider.Verification
        public var attributeTransformations: [OpenAI.Transformation]
        public var enabled: Bool
        public var createdAt: Int64
        public var updatedAt: Int64
        public var description: String?

        public init(
            id: String,
            name: String,
            issuer: String,
            audience: String,
            verification: OpenAI.PlatformProvider.Verification,
            attributeTransformations: [OpenAI.Transformation],
            enabled: Bool,
            createdAt: Int64,
            updatedAt: Int64,
            description: String? = nil
        ) {
            self.id = id
            self.name = name
            self.issuer = issuer
            self.audience = audience
            self.verification = verification
            self.attributeTransformations = attributeTransformations
            self.enabled = enabled
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.object = .organizationWorkloadIdentityProvider
            self.type = .oidc
        }

        private init(
            object: OpenAI.PlatformProvider.Object,
            id: String,
            type: OpenAI.PlatformProvider.TypeValue,
            name: String,
            issuer: String,
            audience: String,
            verification: OpenAI.PlatformProvider.Verification,
            attributeTransformations: [OpenAI.Transformation],
            enabled: Bool,
            createdAt: Int64,
            updatedAt: Int64,
            description: String?
        ) {
            self.object = object
            self.id = id
            self.type = type
            self.name = name
            self.issuer = issuer
            self.audience = audience
            self.verification = verification
            self.attributeTransformations = attributeTransformations
            self.enabled = enabled
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension OpenAI.PlatformProvider.Object {
    public var description: String { rawValue }
}

extension OpenAI.PlatformProvider.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PlatformProvider.Verification {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("uploaded_jwks") { return .uploadedJwksVerification(try OpenAI.UploadedJwksVerification.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("discovery") { return .discoveryVerification(try OpenAI.DiscoveryVerification.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .discoveryVerification(let value): try OpenAI.DiscoveryVerification.coder.json(value)
                case .uploadedJwksVerification(let value): try OpenAI.UploadedJwksVerification.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.PlatformProvider {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationWorkloadIdentityProvider = "organization.workload_identity_provider"
    }
}

extension OpenAI.PlatformProvider {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension OpenAI.PlatformProvider {
    public enum Verification: Hashable, Sendable, JSON.Coded {
        indirect case discoveryVerification(OpenAI.DiscoveryVerification)
        indirect case uploadedJwksVerification(OpenAI.UploadedJwksVerification)
        case other(JSON)
    }
}
