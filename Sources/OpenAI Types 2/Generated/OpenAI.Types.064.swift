public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationWebhookEndpointWithSecretResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.OrganizationWebhookEndpointWithSecretResource.Object
        public var createdAt: Int64
        public var name: String
        public var url: String
        public var eventTypes: [String]
        public var signingSecret: String
        public var signingSecretHint: String?
        public var updatedAt: Int64?

        public init(id: String, createdAt: Int64, name: String, url: String, eventTypes: [String], signingSecret: String, signingSecretHint: String? = nil, updatedAt: Int64? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.name = name
            self.url = url
            self.eventTypes = eventTypes
            self.signingSecret = signingSecret
            self.signingSecretHint = signingSecretHint
            self.updatedAt = updatedAt
            self.object = .webhookEndpoint
        }

        private init(
            id: String,
            object: OpenAI.OrganizationWebhookEndpointWithSecretResource.Object,
            createdAt: Int64,
            name: String,
            url: String,
            eventTypes: [String],
            signingSecret: String,
            signingSecretHint: String?,
            updatedAt: Int64?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.name = name
            self.url = url
            self.eventTypes = eventTypes
            self.signingSecret = signingSecret
            self.signingSecretHint = signingSecretHint
            self.updatedAt = updatedAt
        }
    }
}

extension OpenAI.OrganizationWebhookEndpointWithSecretResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationWebhookEndpointWithSecretResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhookEndpoint = "webhook_endpoint"
    }
}
