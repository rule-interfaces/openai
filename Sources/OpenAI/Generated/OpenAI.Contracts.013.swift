public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.Chat.Completions {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func list(completionId: String, _ query: OpenAI.API.Chat.Completions.Messages.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ChatCompletionMessageList
        }
    }
}

extension OpenAI.API.Chat.Completions.Messages: HTTP.Interface {}

extension OpenAI.API.Chat.Completions.Messages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/chat/completions"
        \.completionId
        "messages"
        HTTP.Query.form(OpenAI.API.Chat.Completions.Messages.Request.ListQuery.self)
    }
}

extension OpenAI.API.Chat.Completions.Messages {
    public enum Request {}
}

extension OpenAI.API.Chat.Completions.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?
        public var order: OpenAI.API.Chat.Completions.Messages.Request.ListQuery.Order?

        public init(after: String? = nil, limit: Int64? = nil, order: OpenAI.API.Chat.Completions.Messages.Request.ListQuery.Order? = nil) {
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension OpenAI.API.Chat.Completions.Messages.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
