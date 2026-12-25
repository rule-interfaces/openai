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

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assistants: Assistants.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenAI.API.Assistants.Request.GetQueryQuery) async throws(OpenAI.Failure) -> OpenAI.ListAssistantsResponse
            func create(_ request: OpenAI.API.Assistants.Request.Create) async throws(OpenAI.Failure) -> OpenAI.AssistantObject
            func get(assistantId: String) async throws(OpenAI.Failure) -> OpenAI.AssistantObject
            func update(assistantId: String, _ request: OpenAI.API.Assistants.Request.Update) async throws(OpenAI.Failure) -> OpenAI.AssistantObject
            func delete(assistantId: String) async throws(OpenAI.Failure) -> OpenAI.DeleteAssistantResponse
        }
    }
}

extension OpenAI.API.Assistants: HTTP.Interface {}

extension OpenAI.API.Assistants.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/assistants"
        HTTP.Query.form(OpenAI.API.Assistants.Request.GetQueryQuery.self)
    }
}

extension OpenAI.API.Assistants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/assistants"
        HTTP.Body.json(OpenAI.API.Assistants.Request.Create.self)
    }
}

extension OpenAI.API.Assistants.GetAssistantId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/assistants"
        \.assistantId
    }
}

extension OpenAI.API.Assistants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/assistants"
        \.assistantId
        HTTP.Body.json(OpenAI.API.Assistants.Request.Update.self)
    }
}

extension OpenAI.API.Assistants.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/assistants"
        \.assistantId
    }
}

extension OpenAI.API.Assistants {
    public enum Request {}
}

extension OpenAI.API.Assistants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Assistants.Request.GetQueryQuery.Order?
        public var after: String?
        public var before: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Assistants.Request.GetQueryQuery.Order? = nil, after: String? = nil, before: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
        }
    }
}

extension OpenAI.API.Assistants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: OpenAI.API.Assistants.Request.Create.Model
        public var name: String?
        public var description: String?
        public var instructions: String?
        public var reasoningEffort: OpenAI.API.Assistants.Request.Create.ReasoningEffort?
        public var tools: [OpenAI.API.Assistants.Request.Create.Tools]?
        public var toolResources: OpenAI.API.Assistants.Request.Create.ToolResources?
        public var metadata: [String: String]?
        public var temperature: Double?
        public var topP: Double?
        public var responseFormat: OpenAI.AssistantsApiResponseFormatOption?

        public init(
            model: OpenAI.API.Assistants.Request.Create.Model,
            name: String? = nil,
            description: String? = nil,
            instructions: String? = nil,
            reasoningEffort: OpenAI.API.Assistants.Request.Create.ReasoningEffort? = nil,
            tools: [OpenAI.API.Assistants.Request.Create.Tools]? = nil,
            toolResources: OpenAI.API.Assistants.Request.Create.ToolResources? = nil,
            metadata: [String: String]? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
        ) {
            self.model = model
            self.name = name
            self.description = description
            self.instructions = instructions
            self.reasoningEffort = reasoningEffort
            self.tools = tools
            self.toolResources = toolResources
            self.metadata = metadata
            self.temperature = temperature
            self.topP = topP
            self.responseFormat = responseFormat
        }
    }
}

extension OpenAI.API.Assistants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var model: OpenAI.API.Assistants.Request.Update.Model?
        public var reasoningEffort: OpenAI.API.Assistants.Request.Update.ReasoningEffort?
        public var name: String?
        public var description: String?
        public var instructions: String?
        public var tools: [OpenAI.API.Assistants.Request.Update.Tools]?
        public var toolResources: OpenAI.API.Assistants.Request.Update.ToolResources?
        public var metadata: [String: String]?
        public var temperature: Double?
        public var topP: Double?
        public var responseFormat: OpenAI.AssistantsApiResponseFormatOption?

        public init(
            model: OpenAI.API.Assistants.Request.Update.Model? = nil,
            reasoningEffort: OpenAI.API.Assistants.Request.Update.ReasoningEffort? = nil,
            name: String? = nil,
            description: String? = nil,
            instructions: String? = nil,
            tools: [OpenAI.API.Assistants.Request.Update.Tools]? = nil,
            toolResources: OpenAI.API.Assistants.Request.Update.ToolResources? = nil,
            metadata: [String: String]? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            responseFormat: OpenAI.AssistantsApiResponseFormatOption? = nil
        ) {
            self.model = model
            self.reasoningEffort = reasoningEffort
            self.name = name
            self.description = description
            self.instructions = instructions
            self.tools = tools
            self.toolResources = toolResources
            self.metadata = metadata
            self.temperature = temperature
            self.topP = topP
            self.responseFormat = responseFormat
        }
    }
}

extension OpenAI.API.Assistants.Request.GetQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Assistants.Request.Create.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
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
        public var rawValue: String {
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
}

extension OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.ObjectValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Static: Hashable, Sendable, JSON.Coded {
        public var maxChunkSizeTokens: Int64
        public var chunkOverlapTokens: Int64

        public init(maxChunkSizeTokens: Int64, chunkOverlapTokens: Int64) {
            self.maxChunkSizeTokens = maxChunkSizeTokens
            self.chunkOverlapTokens = chunkOverlapTokens
        }
    }
}

extension OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var `static`: OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.ObjectValue.Static

        public init(type: String, static: OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.ObjectValue.Static) {
            self.type = type
            self.`static` = `static`
        }
    }
}

extension OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores {
    public enum ChunkingStrategy: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.Object)
        indirect case objectValue(OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.ObjectValue)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("static") {
                        return .objectValue(try OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.ObjectValue.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("auto") {
                        return .object(try OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.Object.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.Object.coder.json(value)
                    case .objectValue(let value): try OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.ObjectValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStores: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?
        public var chunkingStrategy: OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy?
        public var metadata: [String: String]?

        public init(fileIds: [String]? = nil, chunkingStrategy: OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy? = nil, metadata: [String: String]? = nil) {
            self.fileIds = fileIds
            self.chunkingStrategy = chunkingStrategy
            self.metadata = metadata
        }
    }
}

extension OpenAI.API.Assistants.Request.Create.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?

        public init(fileIds: [String]? = nil) {
            self.fileIds = fileIds
        }
    }
}

extension OpenAI.API.Assistants.Request.Create.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var vectorStoreIds: [String]?
        public var vectorStores: [OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores]?

        public init(vectorStoreIds: [String]? = nil, vectorStores: [OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch.VectorStores]? = nil) {
            self.vectorStoreIds = vectorStoreIds
            self.vectorStores = vectorStores
        }
    }
}

extension OpenAI.API.Assistants.Request.Create {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.API.Assistants.Request.Create.Model.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString
                        && [
                            .string("gpt-5"), .string("gpt-5-mini"), .string("gpt-5-nano"), .string("gpt-5-2025-08-07"), .string("gpt-5-mini-2025-08-07"), .string("gpt-5-nano-2025-08-07"),
                            .string("gpt-4.1"), .string("gpt-4.1-mini"), .string("gpt-4.1-nano"), .string("gpt-4.1-2025-04-14"), .string("gpt-4.1-mini-2025-04-14"), .string("gpt-4.1-nano-2025-04-14"),
                            .string("o3-mini"), .string("o3-mini-2025-01-31"), .string("o1"), .string("o1-2024-12-17"), .string("gpt-4o"), .string("gpt-4o-2024-11-20"), .string("gpt-4o-2024-08-06"),
                            .string("gpt-4o-2024-05-13"), .string("gpt-4o-mini"), .string("gpt-4o-mini-2024-07-18"), .string("gpt-4.5-preview"), .string("gpt-4.5-preview-2025-02-27"),
                            .string("gpt-4-turbo"), .string("gpt-4-turbo-2024-04-09"), .string("gpt-4-0125-preview"), .string("gpt-4-turbo-preview"), .string("gpt-4-1106-preview"),
                            .string("gpt-4-vision-preview"), .string("gpt-4"), .string("gpt-4-0314"), .string("gpt-4-0613"), .string("gpt-4-32k"), .string("gpt-4-32k-0314"), .string("gpt-4-32k-0613"),
                            .string("gpt-3.5-turbo"), .string("gpt-3.5-turbo-16k"), .string("gpt-3.5-turbo-0613"), .string("gpt-3.5-turbo-1106"), .string("gpt-3.5-turbo-0125"),
                            .string("gpt-3.5-turbo-16k-0613"),
                        ].contains(json)
                    {
                        return .choice(try OpenAI.API.Assistants.Request.Create.Model.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.API.Assistants.Request.Create.Model.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Assistants.Request.Create {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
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
        public var rawValue: String {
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
}

extension OpenAI.API.Assistants.Request.Create {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case assistantToolsCode(OpenAI.AssistantToolsCode)
        indirect case assistantToolsFileSearch(OpenAI.AssistantToolsFileSearch)
        indirect case assistantToolsFunction(OpenAI.AssistantToolsFunction)
        case other(JSON)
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
}

extension OpenAI.API.Assistants.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResources: Hashable, Sendable, JSON.Coded {
        public var codeInterpreter: OpenAI.API.Assistants.Request.Create.ToolResources.CodeInterpreter?
        public var fileSearch: OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch?

        public init(codeInterpreter: OpenAI.API.Assistants.Request.Create.ToolResources.CodeInterpreter? = nil, fileSearch: OpenAI.API.Assistants.Request.Create.ToolResources.FileSearch? = nil) {
            self.codeInterpreter = codeInterpreter
            self.fileSearch = fileSearch
        }
    }
}

extension OpenAI.API.Assistants.Request.Update.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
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
        public var rawValue: String {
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
}

extension OpenAI.API.Assistants.Request.Update.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?

        public init(fileIds: [String]? = nil) {
            self.fileIds = fileIds
        }
    }
}

extension OpenAI.API.Assistants.Request.Update.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var vectorStoreIds: [String]?

        public init(vectorStoreIds: [String]? = nil) {
            self.vectorStoreIds = vectorStoreIds
        }
    }
}

extension OpenAI.API.Assistants.Request.Update {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.API.Assistants.Request.Update.Model.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString
                        && [
                            .string("gpt-5"), .string("gpt-5-mini"), .string("gpt-5-nano"), .string("gpt-5-2025-08-07"), .string("gpt-5-mini-2025-08-07"), .string("gpt-5-nano-2025-08-07"),
                            .string("gpt-4.1"), .string("gpt-4.1-mini"), .string("gpt-4.1-nano"), .string("gpt-4.1-2025-04-14"), .string("gpt-4.1-mini-2025-04-14"), .string("gpt-4.1-nano-2025-04-14"),
                            .string("o3-mini"), .string("o3-mini-2025-01-31"), .string("o1"), .string("o1-2024-12-17"), .string("gpt-4o"), .string("gpt-4o-2024-11-20"), .string("gpt-4o-2024-08-06"),
                            .string("gpt-4o-2024-05-13"), .string("gpt-4o-mini"), .string("gpt-4o-mini-2024-07-18"), .string("gpt-4.5-preview"), .string("gpt-4.5-preview-2025-02-27"),
                            .string("gpt-4-turbo"), .string("gpt-4-turbo-2024-04-09"), .string("gpt-4-0125-preview"), .string("gpt-4-turbo-preview"), .string("gpt-4-1106-preview"),
                            .string("gpt-4-vision-preview"), .string("gpt-4"), .string("gpt-4-0314"), .string("gpt-4-0613"), .string("gpt-4-32k"), .string("gpt-4-32k-0314"), .string("gpt-4-32k-0613"),
                            .string("gpt-3.5-turbo"), .string("gpt-3.5-turbo-16k"), .string("gpt-3.5-turbo-0613"), .string("gpt-3.5-turbo-1106"), .string("gpt-3.5-turbo-0125"),
                            .string("gpt-3.5-turbo-16k-0613"),
                        ].contains(json)
                    {
                        return .choice(try OpenAI.API.Assistants.Request.Update.Model.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.API.Assistants.Request.Update.Model.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Assistants.Request.Update {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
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
        public var rawValue: String {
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
}

extension OpenAI.API.Assistants.Request.Update {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case assistantToolsCode(OpenAI.AssistantToolsCode)
        indirect case assistantToolsFileSearch(OpenAI.AssistantToolsFileSearch)
        indirect case assistantToolsFunction(OpenAI.AssistantToolsFunction)
        case other(JSON)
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
}

extension OpenAI.API.Assistants.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResources: Hashable, Sendable, JSON.Coded {
        public var codeInterpreter: OpenAI.API.Assistants.Request.Update.ToolResources.CodeInterpreter?
        public var fileSearch: OpenAI.API.Assistants.Request.Update.ToolResources.FileSearch?

        public init(codeInterpreter: OpenAI.API.Assistants.Request.Update.ToolResources.CodeInterpreter? = nil, fileSearch: OpenAI.API.Assistants.Request.Update.ToolResources.FileSearch? = nil) {
            self.codeInterpreter = codeInterpreter
            self.fileSearch = fileSearch
        }
    }
}
