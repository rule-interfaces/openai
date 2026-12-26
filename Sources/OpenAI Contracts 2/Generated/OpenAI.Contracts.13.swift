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

extension OpenAIContracts2.Chat.Completions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func list(completionId: String, _ query: OpenAIContracts2.Chat.Completions.Messages.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ChatCompletionMessageList
        }
    }
}

extension OpenAIContracts2.Chat.Completions.Messages: HTTP.Interface {}

extension OpenAIContracts2.Chat.Completions.Messages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/chat/completions"
        \.completionId
        "messages"
        HTTP.Query.form(OpenAIContracts2.Chat.Completions.Messages.Request.ListQuery.self)
    }
}

extension OpenAIContracts2.Chat.Completions.Messages {
    public enum Request {}
}

extension OpenAIContracts2.Chat.Completions.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?
        public var order: OpenAIContracts2.Chat.Completions.Messages.Request.ListQuery.Order?

        public init(after: String? = nil, limit: Int64? = nil, order: OpenAIContracts2.Chat.Completions.Messages.Request.ListQuery.Order? = nil) {
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension OpenAIContracts2.Chat.Completions.Messages.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Chat.Completions.Messages.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
