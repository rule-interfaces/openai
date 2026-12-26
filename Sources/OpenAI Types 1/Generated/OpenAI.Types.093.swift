public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedWebhookEndpointResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.DeletedWebhookEndpointResource.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .webhookEndpointDeleted
        }

        private init(id: String, object: OpenAI.DeletedWebhookEndpointResource.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.DeletedWebhookEndpointResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.DeletedWebhookEndpointResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhookEndpointDeleted = "webhook_endpoint.deleted"
    }
}
