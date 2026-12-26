public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAIContracts4.Chatkit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Threads: Threads.Interface, Sendable {
        public protocol Interface {
            var items: OpenAIContracts4.Chatkit.Threads.Items { get }
            func get(threadId: String) async throws(OpenAI.Failure) -> OpenAI.ThreadResource
            func delete(threadId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedThreadResource
            func list(_ query: OpenAIContracts4.Chatkit.Threads.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ThreadListResource
        }
    }
}

extension OpenAIContracts4.Chatkit.Threads: HTTP.Interface {}

extension OpenAIContracts4.Chatkit.Threads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/chatkit/threads"
        \.threadId
    }
}

extension OpenAIContracts4.Chatkit.Threads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/chatkit/threads"
        \.threadId
    }
}

extension OpenAIContracts4.Chatkit.Threads.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/chatkit/threads"
        HTTP.Query.form(OpenAIContracts4.Chatkit.Threads.Request.ListQuery.self)
    }
}

extension OpenAIContracts4.Chatkit.Threads {
    public enum Request {}
}

extension OpenAIContracts4.Chatkit.Threads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts4.Chatkit.Threads.Request.ListQuery.Order?
        public var after: String?
        public var before: String?
        public var user: String?

        public init(limit: Int64? = nil, order: OpenAIContracts4.Chatkit.Threads.Request.ListQuery.Order? = nil, after: String? = nil, before: String? = nil, user: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
            self.user = user
        }
    }
}

extension OpenAIContracts4.Chatkit.Threads.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Chatkit.Threads.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
