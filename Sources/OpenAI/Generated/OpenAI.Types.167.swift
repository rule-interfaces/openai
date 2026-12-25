public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedWebhookEndpointResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookEndpointTestResultResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var webhookEndpointId: String
        public var eventType: String
        public var statusCode: Int64
        public var success: Bool

        public init(object: String, webhookEndpointId: String, eventType: String, statusCode: Int64, success: Bool) {
            self.object = object
            self.webhookEndpointId = webhookEndpointId
            self.eventType = eventType
            self.statusCode = statusCode
            self.success = success
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookEventTypeListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [String]

        public init(object: String, data: [String]) {
            self.object = object
            self.data = data
        }
    }
}
