public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDeletedWebhookEndpointResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.OrganizationDeletedWebhookEndpointResource.Object
        public let deleted: OpenAI.OrganizationDeletedWebhookEndpointResource.Deleted

        public init(id: String) {
            self.id = id
            self.object = .webhookEndpointDeleted
            self.deleted = .`true`
        }

        private init(id: String, object: OpenAI.OrganizationDeletedWebhookEndpointResource.Object, deleted: OpenAI.OrganizationDeletedWebhookEndpointResource.Deleted) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.OrganizationDeletedWebhookEndpointResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationDeletedWebhookEndpointResource.Deleted {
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

extension OpenAI.OrganizationDeletedWebhookEndpointResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhookEndpointDeleted = "webhook_endpoint.deleted"
    }
}

extension OpenAI.OrganizationDeletedWebhookEndpointResource {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
