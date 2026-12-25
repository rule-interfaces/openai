public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.Organization {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExternalKeys: ExternalKeys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAI.API.Organization.ExternalKeys.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ListExternalKeysResource
            func create(_ request: OpenAI.V1OrganizationExternalKeysPostRequest) async throws(OpenAI.Failure) -> OpenAI.ExternalKeyResource
            func get(externalKeyId: String) async throws(OpenAI.Failure) -> OpenAI.ExternalKeyResource
            func delete(externalKeyId: String) async throws(OpenAI.Failure) -> OpenAI.ExternalKeyResource
            func validate(externalKeyId: String) async throws(OpenAI.Failure) -> OpenAI.ValidateExternalKeyResource
        }
    }
}

extension OpenAI.API.Organization.ExternalKeys: HTTP.Interface {}

extension OpenAI.API.Organization.ExternalKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/external_keys"
        HTTP.Query.form(OpenAI.API.Organization.ExternalKeys.Request.ListQuery.self)
    }
}

extension OpenAI.API.Organization.ExternalKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/external_keys"
        HTTP.Body.json(OpenAI.V1OrganizationExternalKeysPostRequest.self)
    }
}

extension OpenAI.API.Organization.ExternalKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/external_keys"
        \.externalKeyId
    }
}

extension OpenAI.API.Organization.ExternalKeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/external_keys"
        \.externalKeyId
    }
}

extension OpenAI.API.Organization.ExternalKeys.Validate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/external_keys"
        \.externalKeyId
        "validate"
    }
}

extension OpenAI.API.Organization.ExternalKeys {
    public enum Request {}
}

extension OpenAI.API.Organization.ExternalKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Organization.ExternalKeys.Request.ListQuery.Order?
        public var after: String?
        public var purpose: OpenAI.API.Organization.ExternalKeys.Request.ListQuery.Purpose?

        public init(
            limit: Int64? = nil,
            order: OpenAI.API.Organization.ExternalKeys.Request.ListQuery.Order? = nil,
            after: String? = nil,
            purpose: OpenAI.API.Organization.ExternalKeys.Request.ListQuery.Purpose? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.purpose = purpose
        }
    }
}

extension OpenAI.API.Organization.ExternalKeys.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Organization.ExternalKeys.Request.ListQuery {
    public enum Purpose: String, Hashable, Sendable, Form.Coded {
        case ekm
        case pspDecryption = "psp_decryption"
    }
}
