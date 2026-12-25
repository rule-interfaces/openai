public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            var items: OpenAI.API.Conversations.Items { get }
            func create(_ request: OpenAI.API.Conversations.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ConversationResource
            func get(conversationId: String) async throws(OpenAI.Failure) -> OpenAI.ConversationResource
            func update(conversationId: String, _ request: OpenAI.API.Conversations.Request.Update) async throws(OpenAI.Failure) -> OpenAI.ConversationResource
            func delete(conversationId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedConversationResource
        }
    }
}

extension OpenAI.API.Conversations: HTTP.Interface {}

extension OpenAI.API.Conversations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/conversations"
        HTTP.Body.json(OpenAI.API.Conversations.Request.Create.self)
    }
}

extension OpenAI.API.Conversations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/conversations"
        \.conversationId
    }
}

extension OpenAI.API.Conversations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/conversations"
        \.conversationId
        HTTP.Body.json(OpenAI.API.Conversations.Request.Update.self)
    }
}

extension OpenAI.API.Conversations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/conversations"
        \.conversationId
    }
}

extension OpenAI.API.Conversations {
    public enum Request {}
}

extension OpenAI.API.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: String]?
        public var safetyIdentifier: String?
        public var items: [OpenAI.ConversationInputItem]?

        public init(metadata: [String: String]? = nil, safetyIdentifier: String? = nil, items: [OpenAI.ConversationInputItem]? = nil) {
            self.metadata = metadata
            self.safetyIdentifier = safetyIdentifier
            self.items = items
        }
    }
}

extension OpenAI.API.Conversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: String]?

        public init(metadata: [String: String]? = nil) {
            self.metadata = metadata
        }
    }
}
