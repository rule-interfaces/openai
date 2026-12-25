import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.Responses {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InputItems: InputItems.Interface, Sendable {
        public protocol Interface {
            func listBeta(
                responseId: String,
                _ query: OpenAI.API.Responses.InputItems.Request.ListBetaQuery,
                _ headers: OpenAI.API.Responses.InputItems.Request.ListBetaHeaders
            ) async throws(OpenAI.Failure) -> OpenAI.BetaResponseItemList
            func list(responseId: String, _ query: OpenAI.API.Responses.InputItems.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ResponseItemList
        }
    }
}

extension OpenAI.API.Responses.InputItems: HTTP.Interface {}

extension OpenAI.API.Responses.InputItems.ListBeta: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/responses"
        \.responseId
        "input_items"
        HTTP.Query.Pair("beta", "true")
        HTTP.Query.form(OpenAI.API.Responses.InputItems.Request.ListBetaQuery.self)
        HTTP.Header.record(OpenAI.API.Responses.InputItems.Request.ListBetaHeaders.self)
    }
}

extension OpenAI.API.Responses.InputItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/responses"
        \.responseId
        "input_items"
        HTTP.Query.form(OpenAI.API.Responses.InputItems.Request.ListQuery.self)
    }
}

extension OpenAI.API.Responses.InputItems {
    public enum Request {}
}

extension OpenAI.API.Responses.InputItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBetaQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Responses.InputItems.Request.ListBetaQuery.Order?
        public var after: String?
        public var include: [OpenAI.API.Responses.InputItems.Request.ListBetaQuery.Include]?

        public init(
            limit: Int64? = nil,
            order: OpenAI.API.Responses.InputItems.Request.ListBetaQuery.Order? = nil,
            after: String? = nil,
            include: [OpenAI.API.Responses.InputItems.Request.ListBetaQuery.Include]? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.include = include
        }
    }
}

extension OpenAI.API.Responses.InputItems.Request {
    public struct ListBetaHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var openaiBeta: [String]?

        public init(openaiBeta: [String]? = nil) {
            self.openaiBeta = openaiBeta
        }

        public static var names: [String] { ["openai-beta"] }
        public static var lists: [String] { ["openai-beta"] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(openaiBeta: values.openaiBeta)
        }

        public var values: Values { .init(openaiBeta: openaiBeta) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("openai-beta")
            public var openaiBeta: [String]?

            public init(openaiBeta: [String]? = nil) {
                self.openaiBeta = openaiBeta
            }
        }
    }
}

extension OpenAI.API.Responses.InputItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Responses.InputItems.Request.ListQuery.Order?
        public var after: String?
        public var include: [OpenAI.API.Responses.InputItems.Request.ListQuery.Include]?

        public init(
            limit: Int64? = nil,
            order: OpenAI.API.Responses.InputItems.Request.ListQuery.Order? = nil,
            after: String? = nil,
            include: [OpenAI.API.Responses.InputItems.Request.ListQuery.Include]? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.include = include
        }
    }
}

extension OpenAI.API.Responses.InputItems.Request.ListBetaQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Responses.InputItems.Request.ListBetaQuery {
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

extension OpenAI.API.Responses.InputItems.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Responses.InputItems.Request.ListQuery {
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
