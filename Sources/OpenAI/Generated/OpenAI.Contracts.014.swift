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

extension OpenAI.API.Chat {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            var messages: OpenAI.API.Chat.Completions.Messages { get }
            func list(_ query: OpenAI.API.Chat.Completions.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ChatCompletionList
            func create(_ request: OpenAI.API.Chat.Completions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.CreateChatCompletionResponse
            func get(completionId: String) async throws(OpenAI.Failure) -> OpenAI.CreateChatCompletionResponse
            func update(completionId: String, _ request: OpenAI.API.Chat.Completions.Request.Update) async throws(OpenAI.Failure) -> OpenAI.CreateChatCompletionResponse
            func delete(completionId: String) async throws(OpenAI.Failure) -> OpenAI.ChatCompletionDeleted
        }
    }
}

extension OpenAI.API.Chat.Completions: HTTP.Interface {}

extension OpenAI.API.Chat.Completions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/chat/completions"
        HTTP.Query.form(OpenAI.API.Chat.Completions.Request.ListQuery.self)
    }
}

extension OpenAI.API.Chat.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/chat/completions"
        HTTP.Body.json(OpenAI.API.Chat.Completions.Request.Create.self)
    }
}

extension OpenAI.API.Chat.Completions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/chat/completions"
        \.completionId
    }
}

extension OpenAI.API.Chat.Completions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/chat/completions"
        \.completionId
        HTTP.Body.json(OpenAI.API.Chat.Completions.Request.Update.self)
    }
}

extension OpenAI.API.Chat.Completions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/chat/completions"
        \.completionId
    }
}

extension OpenAI.API.Chat.Completions {
    public enum Request {}
}

extension OpenAI.API.Chat.Completions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var model: String?
        public var metadata: [String: String]?
        public var after: String?
        public var limit: Int64?
        public var order: OpenAI.API.Chat.Completions.Request.ListQuery.Order?

        public init(model: String? = nil, metadata: [String: String]? = nil, after: String? = nil, limit: Int64? = nil, order: OpenAI.API.Chat.Completions.Request.ListQuery.Order? = nil) {
            self.model = model
            self.metadata = metadata
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension OpenAI.API.Chat.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [OpenAI.ChatCompletionRequestMessage]
        public var model: OpenAI.ModelIdsShared
        public var metadata: [String: String]?
        public var topLogprobs: Int64?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?
        public var safetyIdentifier: String?
        public var promptCacheKey: String?
        public var promptCacheRetention: OpenAI.API.Chat.Completions.Request.Create.PromptCacheRetention?
        public var promptCacheOptions: OpenAI.PromptCacheOptionsParam?
        public var serviceTier: OpenAI.API.Chat.Completions.Request.Create.ServiceTier?
        public var modalities: [OpenAI.API.Chat.Completions.Request.Create.Modalities]?
        public var verbosity: OpenAI.API.Chat.Completions.Request.Create.Verbosity?
        public var reasoningEffort: OpenAI.API.Chat.Completions.Request.Create.ReasoningEffort?
        public var maxCompletionTokens: Int64?
        public var frequencyPenalty: Double?
        public var presencePenalty: Double?
        public var webSearchOptions: OpenAI.API.Chat.Completions.Request.Create.WebSearchOptions?
        public var responseFormat: OpenAI.API.Chat.Completions.Request.Create.ResponseFormat?
        public var audio: OpenAI.API.Chat.Completions.Request.Create.Audio?
        public var store: Bool?
        public var moderation: OpenAI.ModerationParam?
        public var stream: Bool?
        public var stop: OpenAI.StopConfiguration?
        public var logitBias: [String: Int64]?
        public var logprobs: Bool?
        public var maxTokens: Int64?
        public var n: Int64?
        public var prediction: OpenAI.PredictionContent?
        public var seed: Int64?
        public var streamOptions: OpenAI.API.Chat.Completions.Request.Create.StreamOptions?
        public var tools: [OpenAI.API.Chat.Completions.Request.Create.Tools]?
        public var toolChoice: OpenAI.ChatCompletionToolChoiceOption?
        public var parallelToolCalls: Bool?
        public var functionCall: OpenAI.API.Chat.Completions.Request.Create.FunctionCall?
        public var functions: [OpenAI.ChatCompletionFunctions]?

        public init(
            messages: [OpenAI.ChatCompletionRequestMessage],
            model: OpenAI.ModelIdsShared,
            metadata: [String: String]? = nil,
            topLogprobs: Int64? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil,
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheRetention: OpenAI.API.Chat.Completions.Request.Create.PromptCacheRetention? = nil,
            promptCacheOptions: OpenAI.PromptCacheOptionsParam? = nil,
            serviceTier: OpenAI.API.Chat.Completions.Request.Create.ServiceTier? = nil,
            modalities: [OpenAI.API.Chat.Completions.Request.Create.Modalities]? = nil,
            verbosity: OpenAI.API.Chat.Completions.Request.Create.Verbosity? = nil,
            reasoningEffort: OpenAI.API.Chat.Completions.Request.Create.ReasoningEffort? = nil,
            maxCompletionTokens: Int64? = nil,
            frequencyPenalty: Double? = nil,
            presencePenalty: Double? = nil,
            webSearchOptions: OpenAI.API.Chat.Completions.Request.Create.WebSearchOptions? = nil,
            responseFormat: OpenAI.API.Chat.Completions.Request.Create.ResponseFormat? = nil,
            audio: OpenAI.API.Chat.Completions.Request.Create.Audio? = nil,
            store: Bool? = nil,
            moderation: OpenAI.ModerationParam? = nil,
            stream: Bool? = nil,
            stop: OpenAI.StopConfiguration? = nil,
            logitBias: [String: Int64]? = nil,
            logprobs: Bool? = nil,
            maxTokens: Int64? = nil,
            n: Int64? = nil,
            prediction: OpenAI.PredictionContent? = nil,
            seed: Int64? = nil,
            streamOptions: OpenAI.API.Chat.Completions.Request.Create.StreamOptions? = nil,
            tools: [OpenAI.API.Chat.Completions.Request.Create.Tools]? = nil,
            toolChoice: OpenAI.ChatCompletionToolChoiceOption? = nil,
            parallelToolCalls: Bool? = nil,
            functionCall: OpenAI.API.Chat.Completions.Request.Create.FunctionCall? = nil,
            functions: [OpenAI.ChatCompletionFunctions]? = nil
        ) {
            self.messages = messages
            self.model = model
            self.metadata = metadata
            self.topLogprobs = topLogprobs
            self.temperature = temperature
            self.topP = topP
            self.user = user
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.promptCacheOptions = promptCacheOptions
            self.serviceTier = serviceTier
            self.modalities = modalities
            self.verbosity = verbosity
            self.reasoningEffort = reasoningEffort
            self.maxCompletionTokens = maxCompletionTokens
            self.frequencyPenalty = frequencyPenalty
            self.presencePenalty = presencePenalty
            self.webSearchOptions = webSearchOptions
            self.responseFormat = responseFormat
            self.audio = audio
            self.store = store
            self.moderation = moderation
            self.stream = stream
            self.stop = stop
            self.logitBias = logitBias
            self.logprobs = logprobs
            self.maxTokens = maxTokens
            self.n = n
            self.prediction = prediction
            self.seed = seed
            self.streamOptions = streamOptions
            self.tools = tools
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.functionCall = functionCall
            self.functions = functions
        }
    }
}

extension OpenAI.API.Chat.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: String]?

        public init(metadata: [String: String]? = nil) {
            self.metadata = metadata
        }
    }
}

extension OpenAI.API.Chat.Completions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Chat.Completions.Request.Create.WebSearchOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserLocation: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var approximate: OpenAI.WebSearchLocation

        public init(type: String, approximate: OpenAI.WebSearchLocation) {
            self.type = type
            self.approximate = approximate
        }
    }
}

extension OpenAI.API.Chat.Completions.Request.Create.WebSearchOptions {
    public enum SearchContextSize: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case medium
        case high
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "low": .low
                case "medium": .medium
                case "high": .high
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Chat.Completions.Request.Create.Audio {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case wav
        case aac
        case mp3
        case flac
        case opus
        case pcm16
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "wav": .wav
                case "aac": .aac
                case "mp3": .mp3
                case "flac": .flac
                case "opus": .opus
                case "pcm16": .pcm16
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .wav: "wav"
            case .aac: "aac"
            case .mp3: "mp3"
            case .flac: "flac"
            case .opus: "opus"
            case .pcm16: "pcm16"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Chat.Completions.Request.Create.FunctionCall {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case auto
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "auto": .auto
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .auto: "auto"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Chat.Completions.Request.Create {
    public enum PromptCacheRetention: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inMemory
        case _24H
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_memory": .inMemory
                case "24h": ._24H
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inMemory: "in_memory"
            case ._24H: "24h"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Chat.Completions.Request.Create {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case `default`
        case flex
        case scale
        case priority
        case fast
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "default": .`default`
                case "flex": .flex
                case "scale": .scale
                case "priority": .priority
                case "fast": .fast
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .`default`: "default"
            case .flex: "flex"
            case .scale: "scale"
            case .priority: "priority"
            case .fast: "fast"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Chat.Completions.Request.Create {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case text
        case audio
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "text": .text
                case "audio": .audio
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .text: "text"
            case .audio: "audio"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Chat.Completions.Request.Create {
    public enum Verbosity: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case medium
        case high
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "low": .low
                case "medium": .medium
                case "high": .high
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Chat.Completions.Request.Create {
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

extension OpenAI.API.Chat.Completions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchOptions: Hashable, Sendable, JSON.Coded {
        public var userLocation: OpenAI.API.Chat.Completions.Request.Create.WebSearchOptions.UserLocation?
        public var searchContextSize: OpenAI.API.Chat.Completions.Request.Create.WebSearchOptions.SearchContextSize?

        public init(
            userLocation: OpenAI.API.Chat.Completions.Request.Create.WebSearchOptions.UserLocation? = nil,
            searchContextSize: OpenAI.API.Chat.Completions.Request.Create.WebSearchOptions.SearchContextSize? = nil
        ) {
            self.userLocation = userLocation
            self.searchContextSize = searchContextSize
        }
    }
}

extension OpenAI.API.Chat.Completions.Request.Create {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded {
        indirect case responseFormatText(OpenAI.ResponseFormatText)
        indirect case responseFormatJsonSchema(OpenAI.ResponseFormatJsonSchema)
        indirect case responseFormatJsonObject(OpenAI.ResponseFormatJsonObject)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("json_schema") { return .responseFormatJsonSchema(try OpenAI.ResponseFormatJsonSchema.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("text") { return .responseFormatText(try OpenAI.ResponseFormatText.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("json_object") { return .responseFormatJsonObject(try OpenAI.ResponseFormatJsonObject.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .responseFormatText(let value): try OpenAI.ResponseFormatText.coder.json(value)
                    case .responseFormatJsonSchema(let value): try OpenAI.ResponseFormatJsonSchema.coder.json(value)
                    case .responseFormatJsonObject(let value): try OpenAI.ResponseFormatJsonObject.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Chat.Completions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var voice: OpenAI.VoiceIdsOrCustomVoice
        public var format: OpenAI.API.Chat.Completions.Request.Create.Audio.Format

        public init(voice: OpenAI.VoiceIdsOrCustomVoice, format: OpenAI.API.Chat.Completions.Request.Create.Audio.Format) {
            self.voice = voice
            self.format = format
        }
    }
}

extension OpenAI.API.Chat.Completions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamOptions: Hashable, Sendable, JSON.Coded {
        public var includeUsage: Bool?
        public var includeObfuscation: Bool?

        public init(includeUsage: Bool? = nil, includeObfuscation: Bool? = nil) {
            self.includeUsage = includeUsage
            self.includeObfuscation = includeObfuscation
        }
    }
}

extension OpenAI.API.Chat.Completions.Request.Create {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionTool(OpenAI.ChatCompletionTool)
        indirect case customToolChatCompletions(OpenAI.CustomToolChatCompletions)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function") { return .chatCompletionTool(try OpenAI.ChatCompletionTool.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom") { return .customToolChatCompletions(try OpenAI.CustomToolChatCompletions.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .chatCompletionTool(let value): try OpenAI.ChatCompletionTool.coder.json(value)
                    case .customToolChatCompletions(let value): try OpenAI.CustomToolChatCompletions.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Chat.Completions.Request.Create {
    public enum FunctionCall: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenAI.API.Chat.Completions.Request.Create.FunctionCall.Choice)
        indirect case chatCompletionFunctionCallOption(OpenAI.ChatCompletionFunctionCallOption)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && OpenAI.has(json, ["name"]) { return .chatCompletionFunctionCallOption(try OpenAI.ChatCompletionFunctionCallOption.coder.parse(json: json)) }
                    if json.isString && [.string("none"), .string("auto")].contains(json) {
                        return .choice(try OpenAI.API.Chat.Completions.Request.Create.FunctionCall.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try OpenAI.API.Chat.Completions.Request.Create.FunctionCall.Choice.coder.json(value)
                    case .chatCompletionFunctionCallOption(let value): try OpenAI.ChatCompletionFunctionCallOption.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
