public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationWebhookEndpointTestResultResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.OrganizationWebhookEndpointTestResultResource.Object
        public var webhookEndpointId: String
        public var eventType: String
        public var statusCode: Int64
        public let success: OpenAI.OrganizationWebhookEndpointTestResultResource.Success

        public init(webhookEndpointId: String, eventType: String, statusCode: Int64) {
            self.webhookEndpointId = webhookEndpointId
            self.eventType = eventType
            self.statusCode = statusCode
            self.object = .webhookEndpointTest
            self.success = .`true`
        }

        private init(
            object: OpenAI.OrganizationWebhookEndpointTestResultResource.Object,
            webhookEndpointId: String,
            eventType: String,
            statusCode: Int64,
            success: OpenAI.OrganizationWebhookEndpointTestResultResource.Success
        ) {
            self.object = object
            self.webhookEndpointId = webhookEndpointId
            self.eventType = eventType
            self.statusCode = statusCode
            self.success = success
        }
    }
}

extension OpenAI.OrganizationWebhookEndpointTestResultResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationWebhookEndpointTestResultResource.Success {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension OpenAI.OrganizationWebhookEndpointTestResultResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhookEndpointTest = "webhook_endpoint.test"
    }
}

extension OpenAI.OrganizationWebhookEndpointTestResultResource {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
