import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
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
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAIContracts3.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var steps: OpenAIContracts3.Threads.Runs.Steps { get }
            func createStream(_ request: OpenAIContracts3.Threads.Runs.Request.CreateRequest) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.AssistantStreamEvent, OpenAI.Failure>
            func create(_ request: OpenAIContracts3.Threads.Runs.Request.CreateRequest) async throws(OpenAI.Failure) -> OpenAI.RunObject
            func get(threadId: String, _ query: OpenAIContracts3.Threads.Runs.Request.GetThreadIdQueryQuery) async throws(OpenAI.Failure) -> OpenAI.ListRunsResponse
            func createStream(
                threadId: String,
                _ query: OpenAIContracts3.Threads.Runs.Request.CreateThreadIdQuery,
                _ request: OpenAIContracts3.Threads.Runs.Request.CreateThreadId
            ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.AssistantStreamEvent, OpenAI.Failure>
            func create(
                threadId: String,
                _ query: OpenAIContracts3.Threads.Runs.Request.CreateThreadIdQuery,
                _ request: OpenAIContracts3.Threads.Runs.Request.CreateThreadId
            ) async throws(OpenAI.Failure) -> OpenAI.RunObject
            func get(threadId: String, runId: String) async throws(OpenAI.Failure) -> OpenAI.RunObject
            func update(threadId: String, runId: String, _ request: OpenAIContracts3.Threads.Runs.Request.Update) async throws(OpenAI.Failure) -> OpenAI.RunObject
            func cancel(threadId: String, runId: String) async throws(OpenAI.Failure) -> OpenAI.RunObject
            func submitToolOutputsStream(
                threadId: String,
                runId: String,
                _ request: OpenAIContracts3.Threads.Runs.Request.SubmitToolOutputs
            ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.AssistantStreamEvent, OpenAI.Failure>
            func submitToolOutputs(threadId: String, runId: String, _ request: OpenAIContracts3.Threads.Runs.Request.SubmitToolOutputs) async throws(OpenAI.Failure) -> OpenAI.RunObject
        }
    }
}

extension OpenAIContracts3.Threads.Runs: HTTP.Interface {}

extension OpenAIContracts3.Threads.Runs.CreateRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/threads/runs"
        HTTP.Body.json(OpenAIContracts3.Threads.Runs.Request.CreateRequest.self, marking: "stream", as: false)
    }
}

extension OpenAIContracts3.Threads.Runs.CreateStreamRequest: HTTP.Streaming {
    public typealias Part = OpenAI.AssistantStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/threads/runs"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(OpenAIContracts3.Threads.Runs.Request.CreateRequest.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.named, end: .word("[DONE]")) }
}

extension OpenAIContracts3.Threads.Runs.GetThreadIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/threads"
        \.threadId
        "runs"
        HTTP.Query.form(OpenAIContracts3.Threads.Runs.Request.GetThreadIdQueryQuery.self)
    }
}

extension OpenAIContracts3.Threads.Runs.CreateThreadId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/threads"
        \.threadId
        "runs"
        HTTP.Query.form(OpenAIContracts3.Threads.Runs.Request.CreateThreadIdQuery.self)
        HTTP.Body.json(OpenAIContracts3.Threads.Runs.Request.CreateThreadId.self, marking: "stream", as: false)
    }
}

extension OpenAIContracts3.Threads.Runs.CreateStreamThreadId: HTTP.Streaming {
    public typealias Part = OpenAI.AssistantStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/threads"
        \.threadId
        "runs"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Query.form(OpenAIContracts3.Threads.Runs.Request.CreateThreadIdQuery.self)
        HTTP.Body.json(OpenAIContracts3.Threads.Runs.Request.CreateThreadId.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.named, end: .word("[DONE]")) }
}

extension OpenAIContracts3.Threads.Runs.GetThreadIdRunId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/threads"
        \.threadId
        "runs"
        \.runId
    }
}

extension OpenAIContracts3.Threads.Runs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/threads"
        \.threadId
        "runs"
        \.runId
        HTTP.Body.json(OpenAIContracts3.Threads.Runs.Request.Update.self)
    }
}

extension OpenAIContracts3.Threads.Runs.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/threads"
        \.threadId
        "runs"
        \.runId
        "cancel"
    }
}

extension OpenAIContracts3.Threads.Runs.SubmitToolOutputs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/threads"
        \.threadId
        "runs"
        \.runId
        "submit_tool_outputs"
        HTTP.Body.json(OpenAIContracts3.Threads.Runs.Request.SubmitToolOutputs.self, marking: "stream", as: false)
    }
}

extension OpenAIContracts3.Threads.Runs.SubmitToolOutputsStream: HTTP.Streaming {
    public typealias Part = OpenAI.AssistantStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/threads"
        \.threadId
        "runs"
        \.runId
        "submit_tool_outputs"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(OpenAIContracts3.Threads.Runs.Request.SubmitToolOutputs.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.named, end: .word("[DONE]")) }
}

extension OpenAIContracts3.Threads.Runs {
    public enum Request {}
}

extension OpenAIContracts3.Threads.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRequest: Hashable, Sendable, JSON.Coded {
        public var assistantId: String
        public var thread: OpenAI.CreateThreadRequest?
        public var model: OpenAIContracts3.Threads.Runs.Request.CreateRequest.Model?
        public var instructions: String?
        public var tools: [OpenAIContracts3.Threads.Runs.Request.CreateRequest.Tools]?
        public var toolResources: OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolResources?
        public var metadata: [String: String]?
        public var temperature: Double?
        public var topP: Double?
        public var maxPromptTokens: Int64?
        public var maxCompletionTokens: Int64?
        public var truncationStrategy: OpenAIContracts3.Threads.Runs.Request.CreateRequest.TruncationStrategy?
        public var toolChoice: OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolChoice?
        public var parallelToolCalls: Bool?
        public var responseFormat: OpenAI.AssistantsApiResponseFormatOption?

        public init(
            assistantId: String,
            thread: OpenAI.CreateThreadRequest? = nil,
            model: OpenAIContracts3.Threads.Runs.Request.CreateRequest.Model? = nil,
            instructions: String? = nil,
            tools: [OpenAIContracts3.Threads.Runs.Request.CreateRequest.Tools]? = nil,
            toolResources: OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolResources? = nil,
            metadata: [String: String]? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            maxPromptTokens: Int64? = nil,
            maxCompletionTokens: Int64? = nil,
            truncationStrategy: OpenAIContracts3.Threads.Runs.Request.CreateRequest.TruncationStrategy? = nil,
            toolChoice: OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolChoice? = nil,
            parallelToolCalls: Bool? = nil,
            responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
        ) {
            self.assistantId = assistantId
            self.thread = thread
            self.model = model
            self.instructions = instructions
            self.tools = tools
            self.toolResources = toolResources
            self.metadata = metadata
            self.temperature = temperature
            self.topP = topP
            self.maxPromptTokens = maxPromptTokens
            self.maxCompletionTokens = maxCompletionTokens
            self.truncationStrategy = truncationStrategy
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.responseFormat = responseFormat
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetThreadIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts3.Threads.Runs.Request.GetThreadIdQueryQuery.Order?
        public var after: String?
        public var before: String?

        public init(limit: Int64? = nil, order: OpenAIContracts3.Threads.Runs.Request.GetThreadIdQueryQuery.Order? = nil, after: String? = nil, before: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateThreadIdQuery: Hashable, Sendable, Form.Coded {
        @Named("include[]")
        public var include: [String]?

        public init(include: [String]? = nil) {
            self.include = include
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThreadId: Hashable, Sendable, JSON.Coded {
        public var assistantId: String
        public var model: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Model?
        public var reasoningEffort: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ReasoningEffort?
        public var instructions: String?
        public var additionalInstructions: String?
        public var additionalMessages: [OpenAI.CreateMessageRequest]?
        public var tools: [OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Tools]?
        public var metadata: [String: String]?
        public var temperature: Double?
        public var topP: Double?
        public var maxPromptTokens: Int64?
        public var maxCompletionTokens: Int64?
        public var truncationStrategy: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.TruncationStrategy?
        public var toolChoice: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ToolChoice?
        public var parallelToolCalls: Bool?
        public var responseFormat: OpenAI.AssistantsApiResponseFormatOption?

        public init(
            assistantId: String,
            model: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Model? = nil,
            reasoningEffort: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ReasoningEffort? = nil,
            instructions: String? = nil,
            additionalInstructions: String? = nil,
            additionalMessages: [OpenAI.CreateMessageRequest]? = nil,
            tools: [OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Tools]? = nil,
            metadata: [String: String]? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            maxPromptTokens: Int64? = nil,
            maxCompletionTokens: Int64? = nil,
            truncationStrategy: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.TruncationStrategy? = nil,
            toolChoice: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ToolChoice? = nil,
            parallelToolCalls: Bool? = nil,
            responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
        ) {
            self.assistantId = assistantId
            self.model = model
            self.reasoningEffort = reasoningEffort
            self.instructions = instructions
            self.additionalInstructions = additionalInstructions
            self.additionalMessages = additionalMessages
            self.tools = tools
            self.metadata = metadata
            self.temperature = temperature
            self.topP = topP
            self.maxPromptTokens = maxPromptTokens
            self.maxCompletionTokens = maxCompletionTokens
            self.truncationStrategy = truncationStrategy
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.responseFormat = responseFormat
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: String]?

        public init(metadata: [String: String]? = nil) {
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitToolOutputs: Hashable, Sendable, JSON.Coded {
        public var toolOutputs: [OpenAIContracts3.Threads.Runs.Request.SubmitToolOutputs.ToolOutputs]

        public init(toolOutputs: [OpenAIContracts3.Threads.Runs.Request.SubmitToolOutputs.ToolOutputs]) {
            self.toolOutputs = toolOutputs
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest.Model.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gpt-5": .gpt5
            case "gpt-5-mini": .gpt5Mini
            case "gpt-5-nano": .gpt5Nano
            case "gpt-5-2025-08-07": .gpt520250807
            case "gpt-5-mini-2025-08-07": .gpt5Mini20250807
            case "gpt-5-nano-2025-08-07": .gpt5Nano20250807
            case "gpt-4.1": .gpt41
            case "gpt-4.1-mini": .gpt41Mini
            case "gpt-4.1-nano": .gpt41Nano
            case "gpt-4.1-2025-04-14": .gpt41202504MinusOne4
            case "gpt-4.1-mini-2025-04-14": .gpt41Mini202504MinusOne4
            case "gpt-4.1-nano-2025-04-14": .gpt41Nano202504MinusOne4
            case "gpt-4o": .gpt4O
            case "gpt-4o-2024-11-20": .gpt4O2024MinusOne120
            case "gpt-4o-2024-08-06": .gpt4O20240806
            case "gpt-4o-2024-05-13": .gpt4O202405MinusOne3
            case "gpt-4o-mini": .gpt4OMini
            case "gpt-4o-mini-2024-07-18": .gpt4OMini202407MinusOne8
            case "gpt-4.5-preview": .gpt45Preview
            case "gpt-4.5-preview-2025-02-27": .gpt45Preview20250227
            case "gpt-4-turbo": .gpt4Turbo
            case "gpt-4-turbo-2024-04-09": .gpt4Turbo20240409
            case "gpt-4-0125-preview": .gpt40125Preview
            case "gpt-4-turbo-preview": .gpt4TurboPreview
            case "gpt-4-1106-preview": .gpt4MinusOne106Preview
            case "gpt-4-vision-preview": .gpt4VisionPreview
            case "gpt-4": .gpt4
            case "gpt-4-0314": .gpt40314
            case "gpt-4-0613": .gpt40613
            case "gpt-4-32k": .gpt432K
            case "gpt-4-32k-0314": .gpt432K0314
            case "gpt-4-32k-0613": .gpt432K0613
            case "gpt-3.5-turbo": .gpt35Turbo
            case "gpt-3.5-turbo-16k": .gpt35TurbominusOne6k
            case "gpt-3.5-turbo-0613": .gpt35Turbo0613
            case "gpt-3.5-turbo-1106": .gpt35TurbominusOne106
            case "gpt-3.5-turbo-0125": .gpt35Turbo0125
            case "gpt-3.5-turbo-16k-0613": .gpt35TurbominusOne6k0613
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gpt5: "gpt-5"
        case .gpt5Mini: "gpt-5-mini"
        case .gpt5Nano: "gpt-5-nano"
        case .gpt520250807: "gpt-5-2025-08-07"
        case .gpt5Mini20250807: "gpt-5-mini-2025-08-07"
        case .gpt5Nano20250807: "gpt-5-nano-2025-08-07"
        case .gpt41: "gpt-4.1"
        case .gpt41Mini: "gpt-4.1-mini"
        case .gpt41Nano: "gpt-4.1-nano"
        case .gpt41202504MinusOne4: "gpt-4.1-2025-04-14"
        case .gpt41Mini202504MinusOne4: "gpt-4.1-mini-2025-04-14"
        case .gpt41Nano202504MinusOne4: "gpt-4.1-nano-2025-04-14"
        case .gpt4O: "gpt-4o"
        case .gpt4O2024MinusOne120: "gpt-4o-2024-11-20"
        case .gpt4O20240806: "gpt-4o-2024-08-06"
        case .gpt4O202405MinusOne3: "gpt-4o-2024-05-13"
        case .gpt4OMini: "gpt-4o-mini"
        case .gpt4OMini202407MinusOne8: "gpt-4o-mini-2024-07-18"
        case .gpt45Preview: "gpt-4.5-preview"
        case .gpt45Preview20250227: "gpt-4.5-preview-2025-02-27"
        case .gpt4Turbo: "gpt-4-turbo"
        case .gpt4Turbo20240409: "gpt-4-turbo-2024-04-09"
        case .gpt40125Preview: "gpt-4-0125-preview"
        case .gpt4TurboPreview: "gpt-4-turbo-preview"
        case .gpt4MinusOne106Preview: "gpt-4-1106-preview"
        case .gpt4VisionPreview: "gpt-4-vision-preview"
        case .gpt4: "gpt-4"
        case .gpt40314: "gpt-4-0314"
        case .gpt40613: "gpt-4-0613"
        case .gpt432K: "gpt-4-32k"
        case .gpt432K0314: "gpt-4-32k-0314"
        case .gpt432K0613: "gpt-4-32k-0613"
        case .gpt35Turbo: "gpt-3.5-turbo"
        case .gpt35TurbominusOne6k: "gpt-3.5-turbo-16k"
        case .gpt35Turbo0613: "gpt-3.5-turbo-0613"
        case .gpt35TurbominusOne106: "gpt-3.5-turbo-1106"
        case .gpt35Turbo0125: "gpt-3.5-turbo-0125"
        case .gpt35TurbominusOne6k0613: "gpt-3.5-turbo-16k-0613"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest.Model {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("gpt-5"),
                        .string("gpt-5-mini"),
                        .string("gpt-5-nano"),
                        .string("gpt-5-2025-08-07"),
                        .string("gpt-5-mini-2025-08-07"),
                        .string("gpt-5-nano-2025-08-07"),
                        .string("gpt-4.1"),
                        .string("gpt-4.1-mini"),
                        .string("gpt-4.1-nano"),
                        .string("gpt-4.1-2025-04-14"),
                        .string("gpt-4.1-mini-2025-04-14"),
                        .string("gpt-4.1-nano-2025-04-14"),
                        .string("gpt-4o"),
                        .string("gpt-4o-2024-11-20"),
                        .string("gpt-4o-2024-08-06"),
                        .string("gpt-4o-2024-05-13"),
                        .string("gpt-4o-mini"),
                        .string("gpt-4o-mini-2024-07-18"),
                        .string("gpt-4.5-preview"),
                        .string("gpt-4.5-preview-2025-02-27"),
                        .string("gpt-4-turbo"),
                        .string("gpt-4-turbo-2024-04-09"),
                        .string("gpt-4-0125-preview"),
                        .string("gpt-4-turbo-preview"),
                        .string("gpt-4-1106-preview"),
                        .string("gpt-4-vision-preview"),
                        .string("gpt-4"),
                        .string("gpt-4-0314"),
                        .string("gpt-4-0613"),
                        .string("gpt-4-32k"),
                        .string("gpt-4-32k-0314"),
                        .string("gpt-4-32k-0613"),
                        .string("gpt-3.5-turbo"),
                        .string("gpt-3.5-turbo-16k"),
                        .string("gpt-3.5-turbo-0613"),
                        .string("gpt-3.5-turbo-1106"),
                        .string("gpt-3.5-turbo-0125"),
                        .string("gpt-3.5-turbo-16k-0613"),
                    ].contains(json)
                {
                    return .choice(try OpenAIContracts3.Threads.Runs.Request.CreateRequest.Model.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAIContracts3.Threads.Runs.Request.CreateRequest.Model.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gpt5
        case gpt5Mini
        case gpt5Nano
        case gpt520250807
        case gpt5Mini20250807
        case gpt5Nano20250807
        case gpt41
        case gpt41Mini
        case gpt41Nano
        case gpt41202504MinusOne4
        case gpt41Mini202504MinusOne4
        case gpt41Nano202504MinusOne4
        case gpt4O
        case gpt4O2024MinusOne120
        case gpt4O20240806
        case gpt4O202405MinusOne3
        case gpt4OMini
        case gpt4OMini202407MinusOne8
        case gpt45Preview
        case gpt45Preview20250227
        case gpt4Turbo
        case gpt4Turbo20240409
        case gpt40125Preview
        case gpt4TurboPreview
        case gpt4MinusOne106Preview
        case gpt4VisionPreview
        case gpt4
        case gpt40314
        case gpt40613
        case gpt432K
        case gpt432K0314
        case gpt432K0613
        case gpt35Turbo
        case gpt35TurbominusOne6k
        case gpt35Turbo0613
        case gpt35TurbominusOne106
        case gpt35Turbo0125
        case gpt35TurbominusOne6k0613
        case other(String)
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest.Tools {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .assistantToolsFunction(try OpenAI.AssistantToolsFunction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter") { return .assistantToolsCode(try OpenAI.AssistantToolsCode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") { return .assistantToolsFileSearch(try OpenAI.AssistantToolsFileSearch.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .assistantToolsCode(let value): try OpenAI.AssistantToolsCode.coder.json(value)
                case .assistantToolsFileSearch(let value): try OpenAI.AssistantToolsFileSearch.coder.json(value)
                case .assistantToolsFunction(let value): try OpenAI.AssistantToolsFunction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?

        public init(fileIds: [String]? = nil) {
            self.fileIds = fileIds
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var vectorStoreIds: [String]?

        public init(vectorStoreIds: [String]? = nil) {
            self.vectorStoreIds = vectorStoreIds
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest.TruncationStrategy.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "last_messages": .lastMessages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .lastMessages: "last_messages"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest.TruncationStrategy {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case lastMessages
        case other(String)
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolChoice.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolChoice {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["type"]) { return .assistantsNamedToolChoice(try OpenAI.AssistantsNamedToolChoice.coder.parse(json: json)) }
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolChoice.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolChoice.Choice.coder.json(value)
                case .assistantsNamedToolChoice(let value): try OpenAI.AssistantsNamedToolChoice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAIContracts3.Threads.Runs.Request.CreateRequest.Model.Choice)
        case other(JSON)
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case assistantToolsCode(OpenAI.AssistantToolsCode)
        indirect case assistantToolsFileSearch(OpenAI.AssistantToolsFileSearch)
        indirect case assistantToolsFunction(OpenAI.AssistantToolsFunction)
        case other(JSON)
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResources: Hashable, Sendable, JSON.Coded {
        public var codeInterpreter: OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolResources.CodeInterpreter?
        public var fileSearch: OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolResources.FileSearch?

        public init(
            codeInterpreter: OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolResources.CodeInterpreter? = nil,
            fileSearch: OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolResources.FileSearch? = nil
        ) {
            self.codeInterpreter = codeInterpreter
            self.fileSearch = fileSearch
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TruncationStrategy: Hashable, Sendable, JSON.Coded {
        public var type: OpenAIContracts3.Threads.Runs.Request.CreateRequest.TruncationStrategy.TypeValue
        public var lastMessages: Int64?

        public init(type: OpenAIContracts3.Threads.Runs.Request.CreateRequest.TruncationStrategy.TypeValue, lastMessages: Int64? = nil) {
            self.type = type
            self.lastMessages = lastMessages
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateRequest {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenAIContracts3.Threads.Runs.Request.CreateRequest.ToolChoice.Choice)
        indirect case assistantsNamedToolChoice(OpenAI.AssistantsNamedToolChoice)
        case other(JSON)
    }
}

extension OpenAIContracts3.Threads.Runs.Request.GetThreadIdQueryQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Threads.Runs.Request.GetThreadIdQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Model.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gpt-5": .gpt5
            case "gpt-5-mini": .gpt5Mini
            case "gpt-5-nano": .gpt5Nano
            case "gpt-5-2025-08-07": .gpt520250807
            case "gpt-5-mini-2025-08-07": .gpt5Mini20250807
            case "gpt-5-nano-2025-08-07": .gpt5Nano20250807
            case "gpt-4.1": .gpt41
            case "gpt-4.1-mini": .gpt41Mini
            case "gpt-4.1-nano": .gpt41Nano
            case "gpt-4.1-2025-04-14": .gpt41202504MinusOne4
            case "gpt-4.1-mini-2025-04-14": .gpt41Mini202504MinusOne4
            case "gpt-4.1-nano-2025-04-14": .gpt41Nano202504MinusOne4
            case "o3-mini": .o3Mini
            case "o3-mini-2025-01-31": .o3Mini20250131
            case "o1": .o1
            case "o1-2024-12-17": .o12024MinusOne2minusOne7
            case "gpt-4o": .gpt4O
            case "gpt-4o-2024-11-20": .gpt4O2024MinusOne120
            case "gpt-4o-2024-08-06": .gpt4O20240806
            case "gpt-4o-2024-05-13": .gpt4O202405MinusOne3
            case "gpt-4o-mini": .gpt4OMini
            case "gpt-4o-mini-2024-07-18": .gpt4OMini202407MinusOne8
            case "gpt-4.5-preview": .gpt45Preview
            case "gpt-4.5-preview-2025-02-27": .gpt45Preview20250227
            case "gpt-4-turbo": .gpt4Turbo
            case "gpt-4-turbo-2024-04-09": .gpt4Turbo20240409
            case "gpt-4-0125-preview": .gpt40125Preview
            case "gpt-4-turbo-preview": .gpt4TurboPreview
            case "gpt-4-1106-preview": .gpt4MinusOne106Preview
            case "gpt-4-vision-preview": .gpt4VisionPreview
            case "gpt-4": .gpt4
            case "gpt-4-0314": .gpt40314
            case "gpt-4-0613": .gpt40613
            case "gpt-4-32k": .gpt432K
            case "gpt-4-32k-0314": .gpt432K0314
            case "gpt-4-32k-0613": .gpt432K0613
            case "gpt-3.5-turbo": .gpt35Turbo
            case "gpt-3.5-turbo-16k": .gpt35TurbominusOne6k
            case "gpt-3.5-turbo-0613": .gpt35Turbo0613
            case "gpt-3.5-turbo-1106": .gpt35TurbominusOne106
            case "gpt-3.5-turbo-0125": .gpt35Turbo0125
            case "gpt-3.5-turbo-16k-0613": .gpt35TurbominusOne6k0613
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gpt5: "gpt-5"
        case .gpt5Mini: "gpt-5-mini"
        case .gpt5Nano: "gpt-5-nano"
        case .gpt520250807: "gpt-5-2025-08-07"
        case .gpt5Mini20250807: "gpt-5-mini-2025-08-07"
        case .gpt5Nano20250807: "gpt-5-nano-2025-08-07"
        case .gpt41: "gpt-4.1"
        case .gpt41Mini: "gpt-4.1-mini"
        case .gpt41Nano: "gpt-4.1-nano"
        case .gpt41202504MinusOne4: "gpt-4.1-2025-04-14"
        case .gpt41Mini202504MinusOne4: "gpt-4.1-mini-2025-04-14"
        case .gpt41Nano202504MinusOne4: "gpt-4.1-nano-2025-04-14"
        case .o3Mini: "o3-mini"
        case .o3Mini20250131: "o3-mini-2025-01-31"
        case .o1: "o1"
        case .o12024MinusOne2minusOne7: "o1-2024-12-17"
        case .gpt4O: "gpt-4o"
        case .gpt4O2024MinusOne120: "gpt-4o-2024-11-20"
        case .gpt4O20240806: "gpt-4o-2024-08-06"
        case .gpt4O202405MinusOne3: "gpt-4o-2024-05-13"
        case .gpt4OMini: "gpt-4o-mini"
        case .gpt4OMini202407MinusOne8: "gpt-4o-mini-2024-07-18"
        case .gpt45Preview: "gpt-4.5-preview"
        case .gpt45Preview20250227: "gpt-4.5-preview-2025-02-27"
        case .gpt4Turbo: "gpt-4-turbo"
        case .gpt4Turbo20240409: "gpt-4-turbo-2024-04-09"
        case .gpt40125Preview: "gpt-4-0125-preview"
        case .gpt4TurboPreview: "gpt-4-turbo-preview"
        case .gpt4MinusOne106Preview: "gpt-4-1106-preview"
        case .gpt4VisionPreview: "gpt-4-vision-preview"
        case .gpt4: "gpt-4"
        case .gpt40314: "gpt-4-0314"
        case .gpt40613: "gpt-4-0613"
        case .gpt432K: "gpt-4-32k"
        case .gpt432K0314: "gpt-4-32k-0314"
        case .gpt432K0613: "gpt-4-32k-0613"
        case .gpt35Turbo: "gpt-3.5-turbo"
        case .gpt35TurbominusOne6k: "gpt-3.5-turbo-16k"
        case .gpt35Turbo0613: "gpt-3.5-turbo-0613"
        case .gpt35TurbominusOne106: "gpt-3.5-turbo-1106"
        case .gpt35Turbo0125: "gpt-3.5-turbo-0125"
        case .gpt35TurbominusOne6k0613: "gpt-3.5-turbo-16k-0613"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Model {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("gpt-5"),
                        .string("gpt-5-mini"),
                        .string("gpt-5-nano"),
                        .string("gpt-5-2025-08-07"),
                        .string("gpt-5-mini-2025-08-07"),
                        .string("gpt-5-nano-2025-08-07"),
                        .string("gpt-4.1"),
                        .string("gpt-4.1-mini"),
                        .string("gpt-4.1-nano"),
                        .string("gpt-4.1-2025-04-14"),
                        .string("gpt-4.1-mini-2025-04-14"),
                        .string("gpt-4.1-nano-2025-04-14"),
                        .string("o3-mini"),
                        .string("o3-mini-2025-01-31"),
                        .string("o1"),
                        .string("o1-2024-12-17"),
                        .string("gpt-4o"),
                        .string("gpt-4o-2024-11-20"),
                        .string("gpt-4o-2024-08-06"),
                        .string("gpt-4o-2024-05-13"),
                        .string("gpt-4o-mini"),
                        .string("gpt-4o-mini-2024-07-18"),
                        .string("gpt-4.5-preview"),
                        .string("gpt-4.5-preview-2025-02-27"),
                        .string("gpt-4-turbo"),
                        .string("gpt-4-turbo-2024-04-09"),
                        .string("gpt-4-0125-preview"),
                        .string("gpt-4-turbo-preview"),
                        .string("gpt-4-1106-preview"),
                        .string("gpt-4-vision-preview"),
                        .string("gpt-4"),
                        .string("gpt-4-0314"),
                        .string("gpt-4-0613"),
                        .string("gpt-4-32k"),
                        .string("gpt-4-32k-0314"),
                        .string("gpt-4-32k-0613"),
                        .string("gpt-3.5-turbo"),
                        .string("gpt-3.5-turbo-16k"),
                        .string("gpt-3.5-turbo-0613"),
                        .string("gpt-3.5-turbo-1106"),
                        .string("gpt-3.5-turbo-0125"),
                        .string("gpt-3.5-turbo-16k-0613"),
                    ].contains(json)
                {
                    return .choice(try OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Model.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Model.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gpt5
        case gpt5Mini
        case gpt5Nano
        case gpt520250807
        case gpt5Mini20250807
        case gpt5Nano20250807
        case gpt41
        case gpt41Mini
        case gpt41Nano
        case gpt41202504MinusOne4
        case gpt41Mini202504MinusOne4
        case gpt41Nano202504MinusOne4
        case o3Mini
        case o3Mini20250131
        case o1
        case o12024MinusOne2minusOne7
        case gpt4O
        case gpt4O2024MinusOne120
        case gpt4O20240806
        case gpt4O202405MinusOne3
        case gpt4OMini
        case gpt4OMini202407MinusOne8
        case gpt45Preview
        case gpt45Preview20250227
        case gpt4Turbo
        case gpt4Turbo20240409
        case gpt40125Preview
        case gpt4TurboPreview
        case gpt4MinusOne106Preview
        case gpt4VisionPreview
        case gpt4
        case gpt40314
        case gpt40613
        case gpt432K
        case gpt432K0314
        case gpt432K0613
        case gpt35Turbo
        case gpt35TurbominusOne6k
        case gpt35Turbo0613
        case gpt35TurbominusOne106
        case gpt35Turbo0125
        case gpt35TurbominusOne6k0613
        case other(String)
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ReasoningEffort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "minimal": .minimal
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .minimal: "minimal"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Tools {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .assistantToolsFunction(try OpenAI.AssistantToolsFunction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter") { return .assistantToolsCode(try OpenAI.AssistantToolsCode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") { return .assistantToolsFileSearch(try OpenAI.AssistantToolsFileSearch.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .assistantToolsCode(let value): try OpenAI.AssistantToolsCode.coder.json(value)
                case .assistantToolsFileSearch(let value): try OpenAI.AssistantToolsFileSearch.coder.json(value)
                case .assistantToolsFunction(let value): try OpenAI.AssistantToolsFunction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId.TruncationStrategy.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "last_messages": .lastMessages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .lastMessages: "last_messages"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId.TruncationStrategy {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case lastMessages
        case other(String)
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ToolChoice.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ToolChoice {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["type"]) { return .assistantsNamedToolChoice(try OpenAI.AssistantsNamedToolChoice.coder.parse(json: json)) }
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ToolChoice.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ToolChoice.Choice.coder.json(value)
                case .assistantsNamedToolChoice(let value): try OpenAI.AssistantsNamedToolChoice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAIContracts3.Threads.Runs.Request.CreateThreadId.Model.Choice)
        case other(JSON)
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case assistantToolsCode(OpenAI.AssistantToolsCode)
        indirect case assistantToolsFileSearch(OpenAI.AssistantToolsFileSearch)
        indirect case assistantToolsFunction(OpenAI.AssistantToolsFunction)
        case other(JSON)
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TruncationStrategy: Hashable, Sendable, JSON.Coded {
        public var type: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.TruncationStrategy.TypeValue
        public var lastMessages: Int64?

        public init(type: OpenAIContracts3.Threads.Runs.Request.CreateThreadId.TruncationStrategy.TypeValue, lastMessages: Int64? = nil) {
            self.type = type
            self.lastMessages = lastMessages
        }
    }
}

extension OpenAIContracts3.Threads.Runs.Request.CreateThreadId {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenAIContracts3.Threads.Runs.Request.CreateThreadId.ToolChoice.Choice)
        indirect case assistantsNamedToolChoice(OpenAI.AssistantsNamedToolChoice)
        case other(JSON)
    }
}

extension OpenAIContracts3.Threads.Runs.Request.SubmitToolOutputs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolOutputs: Hashable, Sendable, JSON.Coded {
        public var toolCallId: String?
        public var output: String?

        public init(toolCallId: String? = nil, output: String? = nil) {
            self.toolCallId = toolCallId
            self.output = output
        }
    }
}
