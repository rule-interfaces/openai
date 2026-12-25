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

extension OpenAI.API.Organization {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WorkloadIdentityProviders: WorkloadIdentityProviders.Interface, Sendable {
        public protocol Interface {
            var federationRules: OpenAI.API.Organization.WorkloadIdentityProviders.FederationRules { get }
            func list(_ query: OpenAI.API.Organization.WorkloadIdentityProviders.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.PlatformProviderListResource
            func create(_ request: OpenAI.API.Organization.WorkloadIdentityProviders.Request.Create) async throws(OpenAI.Failure) -> OpenAI.PlatformProvider
            func get(workloadIdentityProviderId: String) async throws(OpenAI.Failure) -> OpenAI.PlatformProvider
            func update(workloadIdentityProviderId: String, _ request: OpenAI.API.Organization.WorkloadIdentityProviders.Request.Update) async throws(OpenAI.Failure) -> OpenAI.PlatformProvider
            func delete(workloadIdentityProviderId: String) async throws(OpenAI.Failure) -> OpenAI.PlatformProviderDeletedResource
        }
    }
}

extension OpenAI.API.Organization.WorkloadIdentityProviders: HTTP.Interface {}

extension OpenAI.API.Organization.WorkloadIdentityProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/workload_identity_providers"
        HTTP.Query.form(OpenAI.API.Organization.WorkloadIdentityProviders.Request.ListQuery.self)
    }
}

extension OpenAI.API.Organization.WorkloadIdentityProviders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/workload_identity_providers"
        HTTP.Body.json(OpenAI.API.Organization.WorkloadIdentityProviders.Request.Create.self)
    }
}

extension OpenAI.API.Organization.WorkloadIdentityProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/workload_identity_providers"
        \.workloadIdentityProviderId
    }
}

extension OpenAI.API.Organization.WorkloadIdentityProviders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/workload_identity_providers"
        \.workloadIdentityProviderId
        HTTP.Body.json(OpenAI.API.Organization.WorkloadIdentityProviders.Request.Update.self)
    }
}

extension OpenAI.API.Organization.WorkloadIdentityProviders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/workload_identity_providers"
        \.workloadIdentityProviderId
    }
}

extension OpenAI.API.Organization.WorkloadIdentityProviders {
    public enum Request {}
}

extension OpenAI.API.Organization.WorkloadIdentityProviders.Request {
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

extension OpenAI.API.Organization.WorkloadIdentityProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var issuer: String
        public var audience: String
        public var verification: OpenAI.API.Organization.WorkloadIdentityProviders.Request.Create.Verification?
        public var description: String?
        public var attributeTransformations: [OpenAI.TransformationParam]?
        public var enabled: Bool?

        public init(
            name: String,
            type: String,
            issuer: String,
            audience: String,
            verification: OpenAI.API.Organization.WorkloadIdentityProviders.Request.Create.Verification? = nil,
            description: String? = nil,
            attributeTransformations: [OpenAI.TransformationParam]? = nil,
            enabled: Bool? = nil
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

extension OpenAI.API.Organization.WorkloadIdentityProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var issuer: String?
        public var audience: String?
        public var verification: OpenAI.API.Organization.WorkloadIdentityProviders.Request.Update.Verification?
        public var description: String?
        public var attributeTransformations: [OpenAI.TransformationParam]?
        public var enabled: Bool?

        public init(
            name: String? = nil,
            issuer: String? = nil,
            audience: String? = nil,
            verification: OpenAI.API.Organization.WorkloadIdentityProviders.Request.Update.Verification? = nil,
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

extension OpenAI.API.Organization.WorkloadIdentityProviders.Request.Create {
    public enum Verification: Hashable, Sendable, JSON.Coded {
        indirect case discoveryVerificationParam(OpenAI.DiscoveryVerificationParam)
        indirect case uploadedJwksVerificationParam(OpenAI.UploadedJwksVerificationParam)
        case other(JSON)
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
}

extension OpenAI.API.Organization.WorkloadIdentityProviders.Request.Update {
    public enum Verification: Hashable, Sendable, JSON.Coded {
        indirect case discoveryVerificationParam(OpenAI.DiscoveryVerificationParam)
        indirect case uploadedJwksVerificationParam(OpenAI.UploadedJwksVerificationParam)
        case other(JSON)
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
}
