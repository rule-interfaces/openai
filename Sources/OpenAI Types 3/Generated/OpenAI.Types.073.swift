public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookEventTypeListResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.WebhookEventTypeListResource.Object
        public var data: [String]

        public init(data: [String]) {
            self.data = data
            self.object = .list
        }

        private init(object: OpenAI.WebhookEventTypeListResource.Object, data: [String]) {
            self.object = object
            self.data = data
        }
    }
}

extension OpenAI.WebhookEventTypeListResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.WebhookEventTypeListResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
