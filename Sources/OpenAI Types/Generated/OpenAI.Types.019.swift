public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalCompletionsRunDataSource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateEvalCompletionsRunDataSource.TypeValue
        public var source: OpenAI.CreateEvalCompletionsRunDataSource.Source
        public var inputMessages: OpenAI.CreateEvalCompletionsRunDataSource.InputMessages?
        public var samplingParams: OpenAI.CreateEvalCompletionsRunDataSource.SamplingParams?
        public var model: String?

        public init(
            source: OpenAI.CreateEvalCompletionsRunDataSource.Source,
            inputMessages: OpenAI.CreateEvalCompletionsRunDataSource.InputMessages? = nil,
            samplingParams: OpenAI.CreateEvalCompletionsRunDataSource.SamplingParams? = nil,
            model: String? = nil
        ) {
            self.source = source
            self.inputMessages = inputMessages
            self.samplingParams = samplingParams
            self.model = model
            self.type = .completions
        }

        private init(
            type: OpenAI.CreateEvalCompletionsRunDataSource.TypeValue,
            source: OpenAI.CreateEvalCompletionsRunDataSource.Source,
            inputMessages: OpenAI.CreateEvalCompletionsRunDataSource.InputMessages?,
            samplingParams: OpenAI.CreateEvalCompletionsRunDataSource.SamplingParams?,
            model: String?
        ) {
            self.type = type
            self.source = source
            self.inputMessages = inputMessages
            self.samplingParams = samplingParams
            self.model = model
        }
    }
}

extension OpenAI.CreateEvalCompletionsRunDataSource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.TemplateInputMessages.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.TemplateInputMessages.Template {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["role", "content"]) {
                    do throws(JSON.Error) {
                        return .easyInputMessage(try OpenAI.EasyInputMessage.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && OpenAI.has(json, ["role", "content"]) { return .evalItem(try OpenAI.EvalItem.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .easyInputMessage(let value): try OpenAI.EasyInputMessage.coder.json(value)
                case .evalItem(let value): try OpenAI.EvalItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.TemplateInputMessages {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case template
    }
}

extension OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.TemplateInputMessages {
    public enum Template: Hashable, Sendable, JSON.Coded {
        indirect case easyInputMessage(OpenAI.EasyInputMessage)
        indirect case evalItem(OpenAI.EvalItem)
        case other(JSON)
    }
}

extension OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.ItemReferenceInputMessages.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.ItemReferenceInputMessages {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case itemReference = "item_reference"
    }
}

extension OpenAI.CreateEvalCompletionsRunDataSource.InputMessages {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("template") {
                    return .templateInputMessages(try OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.TemplateInputMessages.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("item_reference") {
                    return .itemReferenceInputMessages(try OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.ItemReferenceInputMessages.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .templateInputMessages(let value): try OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.TemplateInputMessages.coder.json(value)
                case .itemReferenceInputMessages(let value): try OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.ItemReferenceInputMessages.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.CreateEvalCompletionsRunDataSource.InputMessages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateInputMessages: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.TemplateInputMessages.TypeValue
        public var template: [OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.TemplateInputMessages.Template]

        public init(template: [OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.TemplateInputMessages.Template]) {
            self.template = template
            self.type = .template
        }

        private init(
            type: OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.TemplateInputMessages.TypeValue,
            template: [OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.TemplateInputMessages.Template]
        ) {
            self.type = type
            self.template = template
        }
    }
}

extension OpenAI.CreateEvalCompletionsRunDataSource.InputMessages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemReferenceInputMessages: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.ItemReferenceInputMessages.TypeValue
        public var itemReference: String

        public init(itemReference: String) {
            self.itemReference = itemReference
            self.type = .itemReference
        }

        private init(type: OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.ItemReferenceInputMessages.TypeValue, itemReference: String) {
            self.type = type
            self.itemReference = itemReference
        }
    }
}

extension OpenAI.CreateEvalCompletionsRunDataSource.SamplingParams.ReasoningEffort {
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

extension OpenAI.CreateEvalCompletionsRunDataSource.SamplingParams.ResponseFormat {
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

extension OpenAI.CreateEvalCompletionsRunDataSource.SamplingParams {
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

extension OpenAI.CreateEvalCompletionsRunDataSource.SamplingParams {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded {
        indirect case responseFormatText(OpenAI.ResponseFormatText)
        indirect case responseFormatJsonSchema(OpenAI.ResponseFormatJsonSchema)
        indirect case responseFormatJsonObject(OpenAI.ResponseFormatJsonObject)
        case other(JSON)
    }
}

extension OpenAI.CreateEvalCompletionsRunDataSource.Source {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file_content") { return .evalJsonlFileContentSource(try OpenAI.EvalJsonlFileContentSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_id") { return .evalJsonlFileIdSource(try OpenAI.EvalJsonlFileIdSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("stored_completions") { return .evalStoredCompletionsSource(try OpenAI.EvalStoredCompletionsSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evalJsonlFileContentSource(let value): try OpenAI.EvalJsonlFileContentSource.coder.json(value)
                case .evalJsonlFileIdSource(let value): try OpenAI.EvalJsonlFileIdSource.coder.json(value)
                case .evalStoredCompletionsSource(let value): try OpenAI.EvalStoredCompletionsSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.CreateEvalCompletionsRunDataSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case completions
    }
}

extension OpenAI.CreateEvalCompletionsRunDataSource {
    public enum InputMessages: Hashable, Sendable, JSON.Coded {
        indirect case templateInputMessages(OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.TemplateInputMessages)
        indirect case itemReferenceInputMessages(OpenAI.CreateEvalCompletionsRunDataSource.InputMessages.ItemReferenceInputMessages)
        case other(JSON)
    }
}

extension OpenAI.CreateEvalCompletionsRunDataSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamplingParams: Hashable, Sendable, JSON.Coded {
        public var reasoningEffort: OpenAI.CreateEvalCompletionsRunDataSource.SamplingParams.ReasoningEffort?
        public var temperature: Double?
        public var maxCompletionTokens: Int64?
        public var topP: Double?
        public var seed: Int64?
        public var responseFormat: OpenAI.CreateEvalCompletionsRunDataSource.SamplingParams.ResponseFormat?
        public var tools: [OpenAI.ChatCompletionTool]?

        public init(
            reasoningEffort: OpenAI.CreateEvalCompletionsRunDataSource.SamplingParams.ReasoningEffort? = nil,
            temperature: Double? = nil,
            maxCompletionTokens: Int64? = nil,
            topP: Double? = nil,
            seed: Int64? = nil,
            responseFormat: OpenAI.CreateEvalCompletionsRunDataSource.SamplingParams.ResponseFormat? = nil,
            tools: [OpenAI.ChatCompletionTool]? = nil
        ) {
            self.reasoningEffort = reasoningEffort
            self.temperature = temperature
            self.maxCompletionTokens = maxCompletionTokens
            self.topP = topP
            self.seed = seed
            self.responseFormat = responseFormat
            self.tools = tools
        }
    }
}

extension OpenAI.CreateEvalCompletionsRunDataSource {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case evalJsonlFileContentSource(OpenAI.EvalJsonlFileContentSource)
        indirect case evalJsonlFileIdSource(OpenAI.EvalJsonlFileIdSource)
        indirect case evalStoredCompletionsSource(OpenAI.EvalStoredCompletionsSource)
        case other(JSON)
    }
}
