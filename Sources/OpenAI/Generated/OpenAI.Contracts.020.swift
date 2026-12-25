public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(conversationId: String, _ query: OpenAI.API.Conversations.Items.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ConversationItemList
            func create(
                conversationId: String,
                _ query: OpenAI.API.Conversations.Items.Request.CreateQuery,
                _ request: OpenAI.API.Conversations.Items.Request.Create
            ) async throws(OpenAI.Failure) -> OpenAI.ConversationItemList
            func get(conversationId: String, itemId: String, _ query: OpenAI.API.Conversations.Items.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.ConversationItem
            func delete(conversationId: String, itemId: String) async throws(OpenAI.Failure) -> OpenAI.ConversationResource
        }
    }
}

extension OpenAI.API.Conversations.Items: HTTP.Interface {}

extension OpenAI.API.Conversations.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/conversations"
        \.conversationId
        "items"
        HTTP.Query.form(OpenAI.API.Conversations.Items.Request.ListQuery.self)
    }
}

extension OpenAI.API.Conversations.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/conversations"
        \.conversationId
        "items"
        HTTP.Query.form(OpenAI.API.Conversations.Items.Request.CreateQuery.self)
        HTTP.Body.json(OpenAI.API.Conversations.Items.Request.Create.self)
    }
}

extension OpenAI.API.Conversations.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/conversations"
        \.conversationId
        "items"
        \.itemId
        HTTP.Query.form(OpenAI.API.Conversations.Items.Request.GetQuery.self)
    }
}

extension OpenAI.API.Conversations.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/conversations"
        \.conversationId
        "items"
        \.itemId
    }
}

extension OpenAI.API.Conversations.Items {
    public enum Request {}
}

extension OpenAI.API.Conversations.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Conversations.Items.Request.ListQuery.Order?
        public var after: String?
        public var include: [OpenAI.API.Conversations.Items.Request.ListQuery.Include]?

        public init(
            limit: Int64? = nil,
            order: OpenAI.API.Conversations.Items.Request.ListQuery.Order? = nil,
            after: String? = nil,
            include: [OpenAI.API.Conversations.Items.Request.ListQuery.Include]? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.include = include
        }
    }
}

extension OpenAI.API.Conversations.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var include: [OpenAI.API.Conversations.Items.Request.CreateQuery.Include]?

        public init(include: [OpenAI.API.Conversations.Items.Request.CreateQuery.Include]? = nil) {
            self.include = include
        }
    }
}

extension OpenAI.API.Conversations.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [OpenAI.ConversationInputItem]

        public init(items: [OpenAI.ConversationInputItem]) {
            self.items = items
        }
    }
}

extension OpenAI.API.Conversations.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: [OpenAI.API.Conversations.Items.Request.GetQuery.Include]?

        public init(include: [OpenAI.API.Conversations.Items.Request.GetQuery.Include]? = nil) {
            self.include = include
        }
    }
}

extension OpenAI.API.Conversations.Items.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Conversations.Items.Request.ListQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded {
        case fileSearchCallResults = "file_search_call.results"
        case webSearchCallResults = "web_search_call.results"
        case webSearchCallActionSources = "web_search_call.action.sources"
        case messageInputImageImageUrl = "message.input_image.image_url"
        case computerCallOutputOutputImageUrl = "computer_call_output.output.image_url"
        case codeInterpreterCallOutputs = "code_interpreter_call.outputs"
        case reasoningEncryptedContent = "reasoning.encrypted_content"
        case messageOutputTextLogprobs = "message.output_text.logprobs"
    }
}

extension OpenAI.API.Conversations.Items.Request.CreateQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded {
        case fileSearchCallResults = "file_search_call.results"
        case webSearchCallResults = "web_search_call.results"
        case webSearchCallActionSources = "web_search_call.action.sources"
        case messageInputImageImageUrl = "message.input_image.image_url"
        case computerCallOutputOutputImageUrl = "computer_call_output.output.image_url"
        case codeInterpreterCallOutputs = "code_interpreter_call.outputs"
        case reasoningEncryptedContent = "reasoning.encrypted_content"
        case messageOutputTextLogprobs = "message.output_text.logprobs"
    }
}

extension OpenAI.API.Conversations.Items.Request.GetQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded {
        case fileSearchCallResults = "file_search_call.results"
        case webSearchCallResults = "web_search_call.results"
        case webSearchCallActionSources = "web_search_call.action.sources"
        case messageInputImageImageUrl = "message.input_image.image_url"
        case computerCallOutputOutputImageUrl = "computer_call_output.output.image_url"
        case codeInterpreterCallOutputs = "code_interpreter_call.outputs"
        case reasoningEncryptedContent = "reasoning.encrypted_content"
        case messageOutputTextLogprobs = "message.output_text.logprobs"
    }
}
