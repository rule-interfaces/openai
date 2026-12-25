public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformFederationRuleDeletedResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var deleted: Bool

        public init(object: String, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformProviderListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.PlatformProvider]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.PlatformProvider], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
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
    public struct DiscoveryVerificationParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var discoveryUrl: String?

        public init(type: String, discoveryUrl: String? = nil) {
            self.type = type
            self.discoveryUrl = discoveryUrl
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadedJwksVerificationParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var jwks: JSON

        public init(type: String, jwks: JSON) {
            self.type = type
            self.jwks = jwks
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformationParam: Hashable, Sendable, JSON.Coded {
        public var attribute: String
        public var expression: String

        public init(attribute: String, expression: String) {
            self.attribute = attribute
            self.expression = expression
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformProvider: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var type: String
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
            object: String,
            id: String,
            type: String,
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

extension OpenAI.PlatformProvider {
    public enum Verification: Hashable, Sendable, JSON.Coded {
        indirect case discoveryVerification(OpenAI.DiscoveryVerification)
        indirect case uploadedJwksVerification(OpenAI.UploadedJwksVerification)
        case other(JSON)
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
}
