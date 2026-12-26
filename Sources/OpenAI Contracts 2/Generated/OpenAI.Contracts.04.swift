import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAIContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Responses: Responses.Interface, Sendable {
        public protocol Interface {
            var compact: OpenAIContracts2.Responses.Compact { get }
            var inputItems: OpenAIContracts2.Responses.InputItems { get }
            var inputTokens: OpenAIContracts2.Responses.InputTokens { get }
            func createBetaStream(
                _ headers: OpenAIContracts2.Responses.Request.CreateBetaHeaders,
                _ request: OpenAIContracts2.Responses.Request.CreateBeta
            ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.BetaResponseStreamEvent, OpenAI.Failure>
            func createBeta(
                _ headers: OpenAIContracts2.Responses.Request.CreateBetaHeaders,
                _ request: OpenAIContracts2.Responses.Request.CreateBeta
            ) async throws(OpenAI.Failure) -> OpenAI.BetaResponse
            func getBetaStream(
                responseId: String,
                _ query: OpenAIContracts2.Responses.Request.GetBetaQuery,
                _ headers: OpenAIContracts2.Responses.Request.GetBetaHeaders
            ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.BetaResponseStreamEvent, OpenAI.Failure>
            func getBeta(
                responseId: String,
                _ query: OpenAIContracts2.Responses.Request.GetBetaQuery,
                _ headers: OpenAIContracts2.Responses.Request.GetBetaHeaders
            ) async throws(OpenAI.Failure) -> OpenAI.BetaResponse
            func deleteBeta(responseId: String, _ headers: OpenAIContracts2.Responses.Request.DeleteBetaHeaders) async throws(OpenAI.Failure) -> OpenAIContracts2.Responses.Reply.DeleteBeta
            func cancelBeta(responseId: String, _ headers: OpenAIContracts2.Responses.Request.CancelBetaHeaders) async throws(OpenAI.Failure) -> OpenAI.BetaResponse
            func createStream(_ request: OpenAIContracts2.Responses.Request.Create) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.ResponseStreamEvent, OpenAI.Failure>
            func create(_ request: OpenAIContracts2.Responses.Request.Create) async throws(OpenAI.Failure) -> OpenAI.Response
            func getStream(responseId: String, _ query: OpenAIContracts2.Responses.Request.GetQuery) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.ResponseStreamEvent, OpenAI.Failure>
            func get(responseId: String, _ query: OpenAIContracts2.Responses.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.Response
            func delete(responseId: String) async throws(OpenAI.Failure) -> OpenAIContracts2.Responses.Reply.Delete
            func cancel(responseId: String) async throws(OpenAI.Failure) -> OpenAI.Response
        }
    }
}

extension OpenAIContracts2.Responses: HTTP.Interface {}

extension OpenAIContracts2.Responses.CreateBeta: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/responses"
        HTTP.Query.Pair("beta", "true")
        HTTP.Header.record(OpenAIContracts2.Responses.Request.CreateBetaHeaders.self)
        HTTP.Body.json(OpenAIContracts2.Responses.Request.CreateBeta.self, marking: "stream", as: false)
    }
}

extension OpenAIContracts2.Responses.CreateBetaStream: HTTP.Streaming {
    public typealias Part = OpenAI.BetaResponseStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/responses"
        HTTP.Query.Pair("beta", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Header.record(OpenAIContracts2.Responses.Request.CreateBetaHeaders.self)
        HTTP.Body.json(OpenAIContracts2.Responses.Request.CreateBeta.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("type", ["response.completed", "response.failed", "response.incomplete"])) }
}

extension OpenAIContracts2.Responses.GetBeta: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/responses"
        \.responseId
        HTTP.Query.Pair("beta", "true")
        HTTP.Query.form(OpenAIContracts2.Responses.Request.GetBetaQuery.self)
        HTTP.Header.record(OpenAIContracts2.Responses.Request.GetBetaHeaders.self)
    }
}

extension OpenAIContracts2.Responses.GetBetaStream: HTTP.Streaming {
    public typealias Part = OpenAI.BetaResponseStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/responses"
        \.responseId
        HTTP.Query.Pair("beta", "true")
        HTTP.Query.Pair("stream", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Query.form(OpenAIContracts2.Responses.Request.GetBetaQuery.self)
        HTTP.Header.record(OpenAIContracts2.Responses.Request.GetBetaHeaders.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("type", ["response.completed", "response.failed", "response.incomplete"])) }
}

extension OpenAIContracts2.Responses.DeleteBeta: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/responses"
        \.responseId
        HTTP.Query.Pair("beta", "true")
        HTTP.Header.record(OpenAIContracts2.Responses.Request.DeleteBetaHeaders.self)
    }
}

extension OpenAIContracts2.Responses.CancelBeta: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/responses"
        \.responseId
        "cancel"
        HTTP.Query.Pair("beta", "true")
        HTTP.Header.record(OpenAIContracts2.Responses.Request.CancelBetaHeaders.self)
    }
}

extension OpenAIContracts2.Responses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/responses"
        HTTP.Body.json(OpenAIContracts2.Responses.Request.Create.self, marking: "stream", as: false)
    }
}

extension OpenAIContracts2.Responses.CreateStream: HTTP.Streaming {
    public typealias Part = OpenAI.ResponseStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/responses"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(OpenAIContracts2.Responses.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("type", ["response.completed", "response.failed", "response.incomplete"])) }
}

extension OpenAIContracts2.Responses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/responses"
        \.responseId
        HTTP.Query.form(OpenAIContracts2.Responses.Request.GetQuery.self)
    }
}

extension OpenAIContracts2.Responses.GetStream: HTTP.Streaming {
    public typealias Part = OpenAI.ResponseStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/responses"
        \.responseId
        HTTP.Query.Pair("stream", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Query.form(OpenAIContracts2.Responses.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("type", ["response.completed", "response.failed", "response.incomplete"])) }
}

extension OpenAIContracts2.Responses.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/responses"
        \.responseId
    }
}

extension OpenAIContracts2.Responses.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/responses"
        \.responseId
        "cancel"
    }
}

extension OpenAIContracts2.Responses {
    public enum Request {}
}

extension OpenAIContracts2.Responses.Request {
    public struct CreateBetaHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var openaiBeta: [String]?

        public init(openaiBeta: [String]? = nil) {
            self.openaiBeta = openaiBeta
        }
    }
}

extension OpenAIContracts2.Responses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBeta: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: String]?
        public var topLogprobs: Int64?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?
        public var safetyIdentifier: String?
        public var promptCacheKey: String?
        public var promptCacheRetention: OpenAIContracts2.Responses.Request.CreateBeta.PromptCacheRetention?
        public var previousResponseId: String?
        public var model: OpenAI.BetaModelIdsResponses?
        public var background: Bool?
        public var maxToolCalls: Int64?
        public var text: OpenAI.BetaResponseTextParam?
        public var tools: [OpenAI.BetaTool]?
        public var toolChoice: OpenAI.BetaToolChoiceParam?
        public var prompt: OpenAIContracts2.Responses.Request.CreateBeta.Prompt?
        public var backgroundOptions: OpenAI.BetaBackgroundOptionsParam?
        public var accessPrograms: OpenAI.BetaAccessProgramsParam?
        public var storageRouting: OpenAI.BetaStorageRoutingParam?
        public var image: OpenAI.BetaImageOptionsParam?
        public var promptCacheOptions: OpenAI.BetaResponsePromptCacheOptionsParam?
        public var serviceTier: OpenAIContracts2.Responses.Request.CreateBeta.ServiceTier?
        public var truncation: OpenAIContracts2.Responses.Request.CreateBeta.Truncation?
        public var reasoning: OpenAI.BetaReasoning?
        public var include: [OpenAIContracts2.Responses.Request.CreateBeta.Include]?
        public var parallelToolCalls: Bool?
        public var store: Bool?
        public var instructions: String?
        public var moderation: OpenAI.BetaModerationParam?
        public var streamOptions: OpenAIContracts2.Responses.Request.CreateBeta.StreamOptions?
        public var conversation: OpenAI.BetaConversationParam?
        public var contextManagement: [OpenAI.BetaContextManagementParam]?
        public var maxOutputTokens: Int64?
        public var multiAgent: OpenAI.BetaMultiAgentParam?
        public var input: OpenAI.BetaInputParam?

        public init(
            metadata: [String: String]? = nil,
            topLogprobs: Int64? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil,
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheRetention: OpenAIContracts2.Responses.Request.CreateBeta.PromptCacheRetention? = nil,
            previousResponseId: String? = nil,
            model: OpenAI.BetaModelIdsResponses? = nil,
            background: Bool? = nil,
            maxToolCalls: Int64? = nil,
            text: OpenAI.BetaResponseTextParam? = nil,
            tools: [OpenAI.BetaTool]? = nil,
            toolChoice: OpenAI.BetaToolChoiceParam? = nil,
            prompt: OpenAIContracts2.Responses.Request.CreateBeta.Prompt? = nil,
            backgroundOptions: OpenAI.BetaBackgroundOptionsParam? = nil,
            accessPrograms: OpenAI.BetaAccessProgramsParam? = nil,
            storageRouting: OpenAI.BetaStorageRoutingParam? = nil,
            image: OpenAI.BetaImageOptionsParam? = nil,
            promptCacheOptions: OpenAI.BetaResponsePromptCacheOptionsParam? = nil,
            serviceTier: OpenAIContracts2.Responses.Request.CreateBeta.ServiceTier? = nil,
            truncation: OpenAIContracts2.Responses.Request.CreateBeta.Truncation? = nil,
            reasoning: OpenAI.BetaReasoning? = nil,
            include: [OpenAIContracts2.Responses.Request.CreateBeta.Include]? = nil,
            parallelToolCalls: Bool? = nil,
            store: Bool? = nil,
            instructions: String? = nil,
            moderation: OpenAI.BetaModerationParam? = nil,
            streamOptions: OpenAIContracts2.Responses.Request.CreateBeta.StreamOptions? = nil,
            conversation: OpenAI.BetaConversationParam? = nil,
            contextManagement: [OpenAI.BetaContextManagementParam]? = nil,
            maxOutputTokens: Int64? = nil,
            multiAgent: OpenAI.BetaMultiAgentParam? = nil,
            input: OpenAI.BetaInputParam? = nil
        ) {
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.previousResponseId = previousResponseId
            self.model = model
            self.background = background
            self.maxToolCalls = maxToolCalls
            self.text = text
            self.tools = tools
            self.toolChoice = toolChoice
            self.prompt = prompt
            self.backgroundOptions = backgroundOptions
            self.accessPrograms = accessPrograms
            self.storageRouting = storageRouting
            self.image = image
            self.promptCacheOptions = promptCacheOptions
            self.serviceTier = serviceTier
            self.truncation = truncation
            self.reasoning = reasoning
            self.include = include
            self.parallelToolCalls = parallelToolCalls
            self.store = store
            self.instructions = instructions
            self.moderation = moderation
            self.streamOptions = streamOptions
            self.conversation = conversation
            self.contextManagement = contextManagement
            self.maxOutputTokens = maxOutputTokens
            self.multiAgent = multiAgent
            self.input = input
        }
    }
}

extension OpenAIContracts2.Responses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBetaQuery: Hashable, Sendable, Form.Coded {
        public var include: [OpenAIContracts2.Responses.Request.GetBetaQuery.Include]?
        public var startingAfter: Int64?
        public var includeObfuscation: Bool?

        public init(include: [OpenAIContracts2.Responses.Request.GetBetaQuery.Include]? = nil, startingAfter: Int64? = nil, includeObfuscation: Bool? = nil) {
            self.include = include
            self.startingAfter = startingAfter
            self.includeObfuscation = includeObfuscation
        }
    }
}

extension OpenAIContracts2.Responses.Request {
    public struct GetBetaHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var openaiBeta: [String]?

        public init(openaiBeta: [String]? = nil) {
            self.openaiBeta = openaiBeta
        }
    }
}

extension OpenAIContracts2.Responses.Request {
    public struct DeleteBetaHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var openaiBeta: [String]?

        public init(openaiBeta: [String]? = nil) {
            self.openaiBeta = openaiBeta
        }
    }
}

extension OpenAIContracts2.Responses.Request {
    public struct CancelBetaHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var openaiBeta: [String]?

        public init(openaiBeta: [String]? = nil) {
            self.openaiBeta = openaiBeta
        }
    }
}

extension OpenAIContracts2.Responses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: String]?
        public var topLogprobs: Int64?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?
        public var safetyIdentifier: String?
        public var promptCacheKey: String?
        public var promptCacheRetention: OpenAIContracts2.Responses.Request.Create.PromptCacheRetention?
        public var previousResponseId: String?
        public var model: OpenAI.ModelIdsResponses?
        public var background: Bool?
        public var maxToolCalls: Int64?
        public var text: OpenAI.ResponseTextParam?
        public var tools: [OpenAI.Tool]?
        public var toolChoice: OpenAI.ToolChoiceParam?
        public var prompt: OpenAIContracts2.Responses.Request.Create.Prompt?
        public var backgroundOptions: OpenAI.BackgroundOptionsParam?
        public var accessPrograms: OpenAI.AccessProgramsParam?
        public var storageRouting: OpenAI.StorageRoutingParam?
        public var image: OpenAI.ImageOptionsParam?
        public var promptCacheOptions: OpenAI.ResponsePromptCacheOptionsParam?
        public var serviceTier: OpenAIContracts2.Responses.Request.Create.ServiceTier?
        public var truncation: OpenAIContracts2.Responses.Request.Create.Truncation?
        public var reasoning: OpenAI.Reasoning?
        public var include: [OpenAIContracts2.Responses.Request.Create.Include]?
        public var parallelToolCalls: Bool?
        public var store: Bool?
        public var instructions: String?
        public var moderation: OpenAI.ModerationParam?
        public var streamOptions: OpenAIContracts2.Responses.Request.Create.StreamOptions?
        public var conversation: OpenAI.ConversationParam?
        public var contextManagement: [OpenAI.ContextManagementParam]?
        public var maxOutputTokens: Int64?
        public var input: OpenAI.InputParam?

        public init(
            metadata: [String: String]? = nil,
            topLogprobs: Int64? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil,
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheRetention: OpenAIContracts2.Responses.Request.Create.PromptCacheRetention? = nil,
            previousResponseId: String? = nil,
            model: OpenAI.ModelIdsResponses? = nil,
            background: Bool? = nil,
            maxToolCalls: Int64? = nil,
            text: OpenAI.ResponseTextParam? = nil,
            tools: [OpenAI.Tool]? = nil,
            toolChoice: OpenAI.ToolChoiceParam? = nil,
            prompt: OpenAIContracts2.Responses.Request.Create.Prompt? = nil,
            backgroundOptions: OpenAI.BackgroundOptionsParam? = nil,
            accessPrograms: OpenAI.AccessProgramsParam? = nil,
            storageRouting: OpenAI.StorageRoutingParam? = nil,
            image: OpenAI.ImageOptionsParam? = nil,
            promptCacheOptions: OpenAI.ResponsePromptCacheOptionsParam? = nil,
            serviceTier: OpenAIContracts2.Responses.Request.Create.ServiceTier? = nil,
            truncation: OpenAIContracts2.Responses.Request.Create.Truncation? = nil,
            reasoning: OpenAI.Reasoning? = nil,
            include: [OpenAIContracts2.Responses.Request.Create.Include]? = nil,
            parallelToolCalls: Bool? = nil,
            store: Bool? = nil,
            instructions: String? = nil,
            moderation: OpenAI.ModerationParam? = nil,
            streamOptions: OpenAIContracts2.Responses.Request.Create.StreamOptions? = nil,
            conversation: OpenAI.ConversationParam? = nil,
            contextManagement: [OpenAI.ContextManagementParam]? = nil,
            maxOutputTokens: Int64? = nil,
            input: OpenAI.InputParam? = nil
        ) {
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.previousResponseId = previousResponseId
            self.model = model
            self.background = background
            self.maxToolCalls = maxToolCalls
            self.text = text
            self.tools = tools
            self.toolChoice = toolChoice
            self.prompt = prompt
            self.backgroundOptions = backgroundOptions
            self.accessPrograms = accessPrograms
            self.storageRouting = storageRouting
            self.image = image
            self.promptCacheOptions = promptCacheOptions
            self.serviceTier = serviceTier
            self.truncation = truncation
            self.reasoning = reasoning
            self.include = include
            self.parallelToolCalls = parallelToolCalls
            self.store = store
            self.instructions = instructions
            self.moderation = moderation
            self.streamOptions = streamOptions
            self.conversation = conversation
            self.contextManagement = contextManagement
            self.maxOutputTokens = maxOutputTokens
            self.input = input
        }
    }
}

extension OpenAIContracts2.Responses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: [OpenAIContracts2.Responses.Request.GetQuery.Include]?
        public var startingAfter: Int64?
        public var includeObfuscation: Bool?

        public init(include: [OpenAIContracts2.Responses.Request.GetQuery.Include]? = nil, startingAfter: Int64? = nil, includeObfuscation: Bool? = nil) {
            self.include = include
            self.startingAfter = startingAfter
            self.includeObfuscation = includeObfuscation
        }
    }
}

extension OpenAIContracts2.Responses {
    public enum Reply {}
}

extension OpenAIContracts2.Responses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBeta: Hashable, Sendable, JSON.Coded {
        public let object: OpenAIContracts2.Responses.Reply.DeleteBeta.Object
        public var deleted: Bool
        public var id: String

        public init(deleted: Bool, id: String) {
            self.deleted = deleted
            self.id = id
            self.object = .responseDeleted
        }

        private init(object: OpenAIContracts2.Responses.Reply.DeleteBeta.Object, deleted: Bool, id: String) {
            self.object = object
            self.deleted = deleted
            self.id = id
        }
    }
}

extension OpenAIContracts2.Responses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let object: OpenAIContracts2.Responses.Reply.Delete.Object
        public var deleted: Bool
        public var id: String

        public init(deleted: Bool, id: String) {
            self.deleted = deleted
            self.id = id
            self.object = .responseDeleted
        }

        private init(object: OpenAIContracts2.Responses.Reply.Delete.Object, deleted: Bool, id: String) {
            self.object = object
            self.deleted = deleted
            self.id = id
        }
    }
}

extension OpenAIContracts2.Responses.Request.CreateBetaHeaders {
    public static var names: [String] { ["openai-beta"] }
    public static var lists: [String] { ["openai-beta"] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(openaiBeta: values.openaiBeta)
    }

    public var values: Values { .init(openaiBeta: openaiBeta) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenAIContracts2.Responses.Request.CreateBetaHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("openai-beta")
        public var openaiBeta: [String]?

        public init(openaiBeta: [String]? = nil) {
            self.openaiBeta = openaiBeta
        }
    }
}

extension OpenAIContracts2.Responses.Request.CreateBeta.PromptCacheRetention {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_memory": .inMemory
            case "24h": ._24H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inMemory: "in_memory"
        case ._24H: "24h"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Responses.Request.CreateBeta.Prompt.Variables {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .betaInputTextContent(try OpenAI.BetaInputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .betaInputImageContent(try OpenAI.BetaInputImageContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .betaInputFileContent(try OpenAI.BetaInputFileContent.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .betaInputTextContent(let value): try OpenAI.BetaInputTextContent.coder.json(value)
                case .betaInputImageContent(let value): try OpenAI.BetaInputImageContent.coder.json(value)
                case .betaInputFileContent(let value): try OpenAI.BetaInputFileContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Responses.Request.CreateBeta.Prompt {
    public enum Variables: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case betaInputTextContent(OpenAI.BetaInputTextContent)
        indirect case betaInputImageContent(OpenAI.BetaInputImageContent)
        indirect case betaInputFileContent(OpenAI.BetaInputFileContent)
        case other(JSON)
    }
}

extension OpenAIContracts2.Responses.Request.CreateBeta.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "default": .`default`
            case "flex": .flex
            case "scale": .scale
            case "priority": .priority
            case "fast": .fast
            case "ultrafast": .ultrafast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .`default`: "default"
        case .flex: "flex"
        case .scale: "scale"
        case .priority: "priority"
        case .fast: "fast"
        case .ultrafast: "ultrafast"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Responses.Request.CreateBeta.Truncation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Responses.Request.CreateBeta.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file_search_call.results": .fileSearchCallResults
            case "web_search_call.results": .webSearchCallResults
            case "web_search_call.action.sources": .webSearchCallActionSources
            case "message.input_image.image_url": .messageInputImageImageUrl
            case "computer_call_output.output.image_url": .computerCallOutputOutputImageUrl
            case "code_interpreter_call.outputs": .codeInterpreterCallOutputs
            case "reasoning.encrypted_content": .reasoningEncryptedContent
            case "message.output_text.logprobs": .messageOutputTextLogprobs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fileSearchCallResults: "file_search_call.results"
        case .webSearchCallResults: "web_search_call.results"
        case .webSearchCallActionSources: "web_search_call.action.sources"
        case .messageInputImageImageUrl: "message.input_image.image_url"
        case .computerCallOutputOutputImageUrl: "computer_call_output.output.image_url"
        case .codeInterpreterCallOutputs: "code_interpreter_call.outputs"
        case .reasoningEncryptedContent: "reasoning.encrypted_content"
        case .messageOutputTextLogprobs: "message.output_text.logprobs"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Responses.Request.CreateBeta {
    public enum PromptCacheRetention: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inMemory
        case _24H
        case other(String)
    }
}

extension OpenAIContracts2.Responses.Request.CreateBeta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompt: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: String?
        public var variables: [String: OpenAIContracts2.Responses.Request.CreateBeta.Prompt.Variables]?

        public init(id: String, version: String? = nil, variables: [String: OpenAIContracts2.Responses.Request.CreateBeta.Prompt.Variables]? = nil) {
            self.id = id
            self.version = version
            self.variables = variables
        }
    }
}

extension OpenAIContracts2.Responses.Request.CreateBeta {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case `default`
        case flex
        case scale
        case priority
        case fast
        case ultrafast
        case other(String)
    }
}

extension OpenAIContracts2.Responses.Request.CreateBeta {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension OpenAIContracts2.Responses.Request.CreateBeta {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fileSearchCallResults
        case webSearchCallResults
        case webSearchCallActionSources
        case messageInputImageImageUrl
        case computerCallOutputOutputImageUrl
        case codeInterpreterCallOutputs
        case reasoningEncryptedContent
        case messageOutputTextLogprobs
        case other(String)
    }
}

extension OpenAIContracts2.Responses.Request.CreateBeta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamOptions: Hashable, Sendable, JSON.Coded {
        public var includeObfuscation: Bool?

        public init(includeObfuscation: Bool? = nil) {
            self.includeObfuscation = includeObfuscation
        }
    }
}

extension OpenAIContracts2.Responses.Request.GetBetaQuery.Include {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Responses.Request.GetBetaQuery {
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

extension OpenAIContracts2.Responses.Request.GetBetaHeaders {
    public static var names: [String] { ["openai-beta"] }
    public static var lists: [String] { ["openai-beta"] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(openaiBeta: values.openaiBeta)
    }

    public var values: Values { .init(openaiBeta: openaiBeta) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenAIContracts2.Responses.Request.GetBetaHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("openai-beta")
        public var openaiBeta: [String]?

        public init(openaiBeta: [String]? = nil) {
            self.openaiBeta = openaiBeta
        }
    }
}

extension OpenAIContracts2.Responses.Request.DeleteBetaHeaders {
    public static var names: [String] { ["openai-beta"] }
    public static var lists: [String] { ["openai-beta"] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(openaiBeta: values.openaiBeta)
    }

    public var values: Values { .init(openaiBeta: openaiBeta) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenAIContracts2.Responses.Request.DeleteBetaHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("openai-beta")
        public var openaiBeta: [String]?

        public init(openaiBeta: [String]? = nil) {
            self.openaiBeta = openaiBeta
        }
    }
}

extension OpenAIContracts2.Responses.Reply.DeleteBeta.Object {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Responses.Reply.DeleteBeta {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseDeleted = "response.deleted"
    }
}

extension OpenAIContracts2.Responses.Request.CancelBetaHeaders {
    public static var names: [String] { ["openai-beta"] }
    public static var lists: [String] { ["openai-beta"] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(openaiBeta: values.openaiBeta)
    }

    public var values: Values { .init(openaiBeta: openaiBeta) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenAIContracts2.Responses.Request.CancelBetaHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("openai-beta")
        public var openaiBeta: [String]?

        public init(openaiBeta: [String]? = nil) {
            self.openaiBeta = openaiBeta
        }
    }
}

extension OpenAIContracts2.Responses.Request.Create.PromptCacheRetention {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_memory": .inMemory
            case "24h": ._24H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inMemory: "in_memory"
        case ._24H: "24h"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Responses.Request.Create.Prompt.Variables {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputTextContent(try OpenAI.InputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImageContent(try OpenAI.InputImageContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputFileContent(try OpenAI.InputFileContent.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .inputTextContent(let value): try OpenAI.InputTextContent.coder.json(value)
                case .inputImageContent(let value): try OpenAI.InputImageContent.coder.json(value)
                case .inputFileContent(let value): try OpenAI.InputFileContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Responses.Request.Create.Prompt {
    public enum Variables: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case inputTextContent(OpenAI.InputTextContent)
        indirect case inputImageContent(OpenAI.InputImageContent)
        indirect case inputFileContent(OpenAI.InputFileContent)
        case other(JSON)
    }
}

extension OpenAIContracts2.Responses.Request.Create.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "default": .`default`
            case "flex": .flex
            case "scale": .scale
            case "priority": .priority
            case "fast": .fast
            case "ultrafast": .ultrafast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .`default`: "default"
        case .flex: "flex"
        case .scale: "scale"
        case .priority: "priority"
        case .fast: "fast"
        case .ultrafast: "ultrafast"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Responses.Request.Create.Truncation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Responses.Request.Create.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file_search_call.results": .fileSearchCallResults
            case "web_search_call.results": .webSearchCallResults
            case "web_search_call.action.sources": .webSearchCallActionSources
            case "message.input_image.image_url": .messageInputImageImageUrl
            case "computer_call_output.output.image_url": .computerCallOutputOutputImageUrl
            case "code_interpreter_call.outputs": .codeInterpreterCallOutputs
            case "reasoning.encrypted_content": .reasoningEncryptedContent
            case "message.output_text.logprobs": .messageOutputTextLogprobs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fileSearchCallResults: "file_search_call.results"
        case .webSearchCallResults: "web_search_call.results"
        case .webSearchCallActionSources: "web_search_call.action.sources"
        case .messageInputImageImageUrl: "message.input_image.image_url"
        case .computerCallOutputOutputImageUrl: "computer_call_output.output.image_url"
        case .codeInterpreterCallOutputs: "code_interpreter_call.outputs"
        case .reasoningEncryptedContent: "reasoning.encrypted_content"
        case .messageOutputTextLogprobs: "message.output_text.logprobs"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Responses.Request.Create {
    public enum PromptCacheRetention: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inMemory
        case _24H
        case other(String)
    }
}

extension OpenAIContracts2.Responses.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompt: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: String?
        public var variables: [String: OpenAIContracts2.Responses.Request.Create.Prompt.Variables]?

        public init(id: String, version: String? = nil, variables: [String: OpenAIContracts2.Responses.Request.Create.Prompt.Variables]? = nil) {
            self.id = id
            self.version = version
            self.variables = variables
        }
    }
}

extension OpenAIContracts2.Responses.Request.Create {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case `default`
        case flex
        case scale
        case priority
        case fast
        case ultrafast
        case other(String)
    }
}

extension OpenAIContracts2.Responses.Request.Create {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension OpenAIContracts2.Responses.Request.Create {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fileSearchCallResults
        case webSearchCallResults
        case webSearchCallActionSources
        case messageInputImageImageUrl
        case computerCallOutputOutputImageUrl
        case codeInterpreterCallOutputs
        case reasoningEncryptedContent
        case messageOutputTextLogprobs
        case other(String)
    }
}

extension OpenAIContracts2.Responses.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamOptions: Hashable, Sendable, JSON.Coded {
        public var includeObfuscation: Bool?

        public init(includeObfuscation: Bool? = nil) {
            self.includeObfuscation = includeObfuscation
        }
    }
}

extension OpenAIContracts2.Responses.Request.GetQuery.Include {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Responses.Request.GetQuery {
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

extension OpenAIContracts2.Responses.Reply.Delete.Object {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Responses.Reply.Delete {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseDeleted = "response.deleted"
    }
}
