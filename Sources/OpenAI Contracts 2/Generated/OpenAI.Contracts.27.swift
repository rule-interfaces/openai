public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAIContracts2.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WorkloadIdentityProviders: WorkloadIdentityProviders.Interface, Sendable {
        public protocol Interface {
            var federationRules: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules { get }
            func list(_ query: OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.PlatformProviderListResource
            func create(_ request: OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Create) async throws(OpenAI.Failure) -> OpenAI.PlatformProvider
            func get(workloadIdentityProviderId: String) async throws(OpenAI.Failure) -> OpenAI.PlatformProvider
            func update(workloadIdentityProviderId: String, _ request: OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Update) async throws(OpenAI.Failure) -> OpenAI.PlatformProvider
            func delete(workloadIdentityProviderId: String) async throws(OpenAI.Failure) -> OpenAI.PlatformProviderDeletedResource
        }
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders: HTTP.Interface {}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/workload_identity_providers"
        HTTP.Query.form(OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.ListQuery.self)
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/workload_identity_providers"
        HTTP.Body.json(OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Create.self)
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/workload_identity_providers"
        \.workloadIdentityProviderId
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/workload_identity_providers"
        \.workloadIdentityProviderId
        HTTP.Body.json(OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Update.self)
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/workload_identity_providers"
        \.workloadIdentityProviderId
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders {
    public enum Request {}
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: String?
        public var after: String?

        public init(limit: Int64? = nil, order: String? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Create.TypeValue
        public var issuer: String
        public var audience: String
        public var verification: OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Create.Verification?
        public var description: String?
        public var attributeTransformations: [OpenAI.TransformationParam]?
        public var enabled: Bool?

        public init(
            name: String,
            issuer: String,
            audience: String,
            verification: OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Create.Verification? = nil,
            description: String? = nil,
            attributeTransformations: [OpenAI.TransformationParam]? = nil,
            enabled: Bool? = nil
        ) {
            self.name = name
            self.issuer = issuer
            self.audience = audience
            self.verification = verification
            self.description = description
            self.attributeTransformations = attributeTransformations
            self.enabled = enabled
            self.type = .oidc
        }

        private init(
            name: String,
            type: OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Create.TypeValue,
            issuer: String,
            audience: String,
            verification: OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Create.Verification?,
            description: String?,
            attributeTransformations: [OpenAI.TransformationParam]?,
            enabled: Bool?
        ) {
            self.name = name
            self.type = type
            self.issuer = issuer
            self.audience = audience
            self.verification = verification
            self.description = description
            self.attributeTransformations = attributeTransformations
            self.enabled = enabled
        }
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var issuer: String?
        public var audience: String?
        public var verification: OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Update.Verification?
        public var description: String?
        public var attributeTransformations: [OpenAI.TransformationParam]?
        public var enabled: Bool?

        public init(
            name: String? = nil,
            issuer: String? = nil,
            audience: String? = nil,
            verification: OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Update.Verification? = nil,
            description: String? = nil,
            attributeTransformations: [OpenAI.TransformationParam]? = nil,
            enabled: Bool? = nil
        ) {
            self.name = name
            self.issuer = issuer
            self.audience = audience
            self.verification = verification
            self.description = description
            self.attributeTransformations = attributeTransformations
            self.enabled = enabled
        }
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Create.Verification {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("uploaded_jwks") { return .uploadedJwksVerificationParam(try OpenAI.UploadedJwksVerificationParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("discovery") { return .discoveryVerificationParam(try OpenAI.DiscoveryVerificationParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .discoveryVerificationParam(let value): try OpenAI.DiscoveryVerificationParam.coder.json(value)
                case .uploadedJwksVerificationParam(let value): try OpenAI.UploadedJwksVerificationParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Create {
    public enum Verification: Hashable, Sendable, JSON.Coded {
        indirect case discoveryVerificationParam(OpenAI.DiscoveryVerificationParam)
        indirect case uploadedJwksVerificationParam(OpenAI.UploadedJwksVerificationParam)
        case other(JSON)
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Update.Verification {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("uploaded_jwks") { return .uploadedJwksVerificationParam(try OpenAI.UploadedJwksVerificationParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("discovery") { return .discoveryVerificationParam(try OpenAI.DiscoveryVerificationParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .discoveryVerificationParam(let value): try OpenAI.DiscoveryVerificationParam.coder.json(value)
                case .uploadedJwksVerificationParam(let value): try OpenAI.UploadedJwksVerificationParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Update {
    public enum Verification: Hashable, Sendable, JSON.Coded {
        indirect case discoveryVerificationParam(OpenAI.DiscoveryVerificationParam)
        indirect case uploadedJwksVerificationParam(OpenAI.UploadedJwksVerificationParam)
        case other(JSON)
    }
}
