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
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAIContracts2.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(conversationId: String, _ query: OpenAIContracts2.Conversations.Items.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ConversationItemList
            func create(
                conversationId: String,
                _ query: OpenAIContracts2.Conversations.Items.Request.CreateQuery,
                _ request: OpenAIContracts2.Conversations.Items.Request.Create
            ) async throws(OpenAI.Failure) -> OpenAI.ConversationItemList
            func get(conversationId: String, itemId: String, _ query: OpenAIContracts2.Conversations.Items.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.ConversationItem
            func delete(conversationId: String, itemId: String) async throws(OpenAI.Failure) -> OpenAI.ConversationResource
        }
    }
}

extension OpenAIContracts2.Conversations.Items: HTTP.Interface {}

extension OpenAIContracts2.Conversations.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/conversations"
        \.conversationId
        "items"
        HTTP.Query.form(OpenAIContracts2.Conversations.Items.Request.ListQuery.self)
    }
}

extension OpenAIContracts2.Conversations.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/conversations"
        \.conversationId
        "items"
        HTTP.Query.form(OpenAIContracts2.Conversations.Items.Request.CreateQuery.self)
        HTTP.Body.json(OpenAIContracts2.Conversations.Items.Request.Create.self)
    }
}

extension OpenAIContracts2.Conversations.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/conversations"
        \.conversationId
        "items"
        \.itemId
        HTTP.Query.form(OpenAIContracts2.Conversations.Items.Request.GetQuery.self)
    }
}

extension OpenAIContracts2.Conversations.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/conversations"
        \.conversationId
        "items"
        \.itemId
    }
}

extension OpenAIContracts2.Conversations.Items {
    public enum Request {}
}

extension OpenAIContracts2.Conversations.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts2.Conversations.Items.Request.ListQuery.Order?
        public var after: String?
        public var include: [OpenAIContracts2.Conversations.Items.Request.ListQuery.Include]?

        public init(
            limit: Int64? = nil,
            order: OpenAIContracts2.Conversations.Items.Request.ListQuery.Order? = nil,
            after: String? = nil,
            include: [OpenAIContracts2.Conversations.Items.Request.ListQuery.Include]? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.include = include
        }
    }
}

extension OpenAIContracts2.Conversations.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var include: [OpenAIContracts2.Conversations.Items.Request.CreateQuery.Include]?

        public init(include: [OpenAIContracts2.Conversations.Items.Request.CreateQuery.Include]? = nil) {
            self.include = include
        }
    }
}

extension OpenAIContracts2.Conversations.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [OpenAI.ConversationInputItem]

        public init(items: [OpenAI.ConversationInputItem]) {
            self.items = items
        }
    }
}

extension OpenAIContracts2.Conversations.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: [OpenAIContracts2.Conversations.Items.Request.GetQuery.Include]?

        public init(include: [OpenAIContracts2.Conversations.Items.Request.GetQuery.Include]? = nil) {
            self.include = include
        }
    }
}

extension OpenAIContracts2.Conversations.Items.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Conversations.Items.Request.ListQuery.Include {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Conversations.Items.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts2.Conversations.Items.Request.ListQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension OpenAIContracts2.Conversations.Items.Request.CreateQuery.Include {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Conversations.Items.Request.CreateQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension OpenAIContracts2.Conversations.Items.Request.GetQuery.Include {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Conversations.Items.Request.GetQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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
