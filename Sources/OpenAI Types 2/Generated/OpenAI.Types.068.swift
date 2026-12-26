public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationWebhookEventTypeListResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.OrganizationWebhookEventTypeListResource.Object
        public var data: [String]

        public init(data: [String]) {
            self.data = data
            self.object = .list
        }

        private init(object: OpenAI.OrganizationWebhookEventTypeListResource.Object, data: [String]) {
            self.object = object
            self.data = data
        }
    }
}

extension OpenAI.OrganizationWebhookEventTypeListResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationWebhookEventTypeListResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
