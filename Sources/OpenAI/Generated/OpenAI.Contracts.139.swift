public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.Chatkit {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Threads: Threads.Interface, Sendable {
        public protocol Interface {
            var items: OpenAI.API.Chatkit.Threads.Items { get }
            func get(threadId: String) async throws(OpenAI.Failure) -> OpenAI.ThreadResource
            func delete(threadId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedThreadResource
            func list(_ query: OpenAI.API.Chatkit.Threads.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ThreadListResource
        }
    }
}

extension OpenAI.API.Chatkit.Threads: HTTP.Interface {}

extension OpenAI.API.Chatkit.Threads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/chatkit/threads"
        \.threadId
    }
}

extension OpenAI.API.Chatkit.Threads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/chatkit/threads"
        \.threadId
    }
}

extension OpenAI.API.Chatkit.Threads.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/chatkit/threads"
        HTTP.Query.form(OpenAI.API.Chatkit.Threads.Request.ListQuery.self)
    }
}

extension OpenAI.API.Chatkit.Threads {
    public enum Request {}
}

extension OpenAI.API.Chatkit.Threads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Chatkit.Threads.Request.ListQuery.Order?
        public var after: String?
        public var before: String?
        public var user: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Chatkit.Threads.Request.ListQuery.Order? = nil, after: String? = nil, before: String? = nil, user: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
            self.user = user
        }
    }
}

extension OpenAI.API.Chatkit.Threads.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
