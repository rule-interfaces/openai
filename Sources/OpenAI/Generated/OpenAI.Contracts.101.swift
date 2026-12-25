import Coder_Macros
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
    public struct WebhookEndpoints: WebhookEndpoints.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAI.API.Organization.WebhookEndpoints.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointListResource
            func create(_ request: OpenAI.API.Organization.WebhookEndpoints.Request.Create) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointWithSecretResource
            func get(webhookEndpointId: String) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointBody
            func update(webhookEndpointId: String, _ request: OpenAI.API.Organization.WebhookEndpoints.Request.Update) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointBody
            func delete(webhookEndpointId: String) async throws(OpenAI.Failure) -> OpenAI.OrganizationDeletedWebhookEndpointResource
            func rotateSecret(
                webhookEndpointId: String,
                _ request: OpenAI.API.Organization.WebhookEndpoints.Request.RotateSecret
            ) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointWithSecretResource
            func test(webhookEndpointId: String, _ request: OpenAI.API.Organization.WebhookEndpoints.Request.Test) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointTestResultResource
        }
    }
}

extension OpenAI.API.Organization.WebhookEndpoints: HTTP.Interface {}

extension OpenAI.API.Organization.WebhookEndpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/webhook_endpoints"
        HTTP.Query.form(OpenAI.API.Organization.WebhookEndpoints.Request.ListQuery.self)
    }
}

extension OpenAI.API.Organization.WebhookEndpoints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/webhook_endpoints"
        HTTP.Body.json(OpenAI.API.Organization.WebhookEndpoints.Request.Create.self)
    }
}

extension OpenAI.API.Organization.WebhookEndpoints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/webhook_endpoints"
        \.webhookEndpointId
    }
}

extension OpenAI.API.Organization.WebhookEndpoints.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/webhook_endpoints"
        \.webhookEndpointId
        HTTP.Body.json(OpenAI.API.Organization.WebhookEndpoints.Request.Update.self)
    }
}

extension OpenAI.API.Organization.WebhookEndpoints.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/webhook_endpoints"
        \.webhookEndpointId
    }
}

extension OpenAI.API.Organization.WebhookEndpoints.RotateSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/webhook_endpoints"
        \.webhookEndpointId
        "rotate_secret"
        HTTP.Body.json(OpenAI.API.Organization.WebhookEndpoints.Request.RotateSecret.self)
    }
}

extension OpenAI.API.Organization.WebhookEndpoints.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/webhook_endpoints"
        \.webhookEndpointId
        "test"
        HTTP.Body.json(OpenAI.API.Organization.WebhookEndpoints.Request.Test.self)
    }
}

extension OpenAI.API.Organization.WebhookEndpoints {
    public enum Request {}
}

extension OpenAI.API.Organization.WebhookEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var order: OpenAI.API.Organization.WebhookEndpoints.Request.ListQuery.Order?

        public init(limit: Int64? = nil, after: String? = nil, order: OpenAI.API.Organization.WebhookEndpoints.Request.ListQuery.Order? = nil) {
            self.limit = limit
            self.after = after
            self.order = order
        }
    }
}

extension OpenAI.API.Organization.WebhookEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: String
        public var eventTypes: [String]

        public init(name: String, url: String, eventTypes: [String]) {
            self.name = name
            self.url = url
            self.eventTypes = eventTypes
        }
    }
}

extension OpenAI.API.Organization.WebhookEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var url: String?
        public var eventTypes: [String]?

        public init(name: String? = nil, url: String? = nil, eventTypes: [String]? = nil) {
            self.name = name
            self.url = url
            self.eventTypes = eventTypes
        }
    }
}

extension OpenAI.API.Organization.WebhookEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateSecret: Hashable, Sendable, JSON.Coded {
        @Named("keep_old_secret_active_for_24_hours")
        public var keepOldSecretActiveFor24Hours: Bool?

        public init(keepOldSecretActiveFor24Hours: Bool? = nil) {
            self.keepOldSecretActiveFor24Hours = keepOldSecretActiveFor24Hours
        }
    }
}

extension OpenAI.API.Organization.WebhookEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var eventType: String

        public init(eventType: String) {
            self.eventType = eventType
        }
    }
}

extension OpenAI.API.Organization.WebhookEndpoints.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
