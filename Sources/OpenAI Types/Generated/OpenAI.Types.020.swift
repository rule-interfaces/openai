public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalResponsesRunDataSource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateEvalResponsesRunDataSource.TypeValue
        public var source: OpenAI.CreateEvalResponsesRunDataSource.Source
        public var inputMessages: OpenAI.CreateEvalResponsesRunDataSource.InputMessages?
        public var samplingParams: OpenAI.CreateEvalResponsesRunDataSource.SamplingParams?
        public var model: String?

        public init(
            source: OpenAI.CreateEvalResponsesRunDataSource.Source,
            inputMessages: OpenAI.CreateEvalResponsesRunDataSource.InputMessages? = nil,
            samplingParams: OpenAI.CreateEvalResponsesRunDataSource.SamplingParams? = nil,
            model: String? = nil
        ) {
            self.source = source
            self.inputMessages = inputMessages
            self.samplingParams = samplingParams
            self.model = model
            self.type = .responses
        }

        private init(
            type: OpenAI.CreateEvalResponsesRunDataSource.TypeValue,
            source: OpenAI.CreateEvalResponsesRunDataSource.Source,
            inputMessages: OpenAI.CreateEvalResponsesRunDataSource.InputMessages?,
            samplingParams: OpenAI.CreateEvalResponsesRunDataSource.SamplingParams?,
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

extension OpenAI.CreateEvalResponsesRunDataSource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object.Template {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["role", "content"]) {
                    do throws(JSON.Error) {
                        return .object(try OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object.Template.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && OpenAI.has(json, ["role", "content"]) { return .evalItem(try OpenAI.EvalItem.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object.Template.Object.coder.json(value)
                case .evalItem(let value): try OpenAI.EvalItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object.Template {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: String

        public init(role: String, content: String) {
            self.role = role
            self.content = content
        }
    }
}

extension OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case template
    }
}

extension OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object {
    public enum Template: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object.Template.Object)
        indirect case evalItem(OpenAI.EvalItem)
        case other(JSON)
    }
}

extension OpenAI.CreateEvalResponsesRunDataSource.InputMessages.ObjectValue.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateEvalResponsesRunDataSource.InputMessages.ObjectValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case itemReference = "item_reference"
    }
}

extension OpenAI.CreateEvalResponsesRunDataSource.InputMessages {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("template") { return .object(try OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("item_reference") { return .objectValue(try OpenAI.CreateEvalResponsesRunDataSource.InputMessages.ObjectValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object.coder.json(value)
                case .objectValue(let value): try OpenAI.CreateEvalResponsesRunDataSource.InputMessages.ObjectValue.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.CreateEvalResponsesRunDataSource.InputMessages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object.TypeValue
        public var template: [OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object.Template]

        public init(template: [OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object.Template]) {
            self.template = template
            self.type = .template
        }

        private init(type: OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object.TypeValue, template: [OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object.Template]) {
            self.type = type
            self.template = template
        }
    }
}

extension OpenAI.CreateEvalResponsesRunDataSource.InputMessages {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateEvalResponsesRunDataSource.InputMessages.ObjectValue.TypeValue
        public var itemReference: String

        public init(itemReference: String) {
            self.itemReference = itemReference
            self.type = .itemReference
        }

        private init(type: OpenAI.CreateEvalResponsesRunDataSource.InputMessages.ObjectValue.TypeValue, itemReference: String) {
            self.type = type
            self.itemReference = itemReference
        }
    }
}

extension OpenAI.CreateEvalResponsesRunDataSource.SamplingParams.ReasoningEffort {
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

extension OpenAI.CreateEvalResponsesRunDataSource.SamplingParams {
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

extension OpenAI.CreateEvalResponsesRunDataSource.SamplingParams {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.TextResponseFormatConfiguration?

        public init(format: OpenAI.TextResponseFormatConfiguration? = nil) {
            self.format = format
        }
    }
}

extension OpenAI.CreateEvalResponsesRunDataSource.Source {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file_content") { return .evalJsonlFileContentSource(try OpenAI.EvalJsonlFileContentSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_id") { return .evalJsonlFileIdSource(try OpenAI.EvalJsonlFileIdSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("responses") { return .evalResponsesSource(try OpenAI.EvalResponsesSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .evalJsonlFileContentSource(let value): try OpenAI.EvalJsonlFileContentSource.coder.json(value)
                case .evalJsonlFileIdSource(let value): try OpenAI.EvalJsonlFileIdSource.coder.json(value)
                case .evalResponsesSource(let value): try OpenAI.EvalResponsesSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.CreateEvalResponsesRunDataSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responses
    }
}

extension OpenAI.CreateEvalResponsesRunDataSource {
    public enum InputMessages: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.CreateEvalResponsesRunDataSource.InputMessages.Object)
        indirect case objectValue(OpenAI.CreateEvalResponsesRunDataSource.InputMessages.ObjectValue)
        case other(JSON)
    }
}

extension OpenAI.CreateEvalResponsesRunDataSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamplingParams: Hashable, Sendable, JSON.Coded {
        public var reasoningEffort: OpenAI.CreateEvalResponsesRunDataSource.SamplingParams.ReasoningEffort?
        public var temperature: Double?
        public var maxCompletionTokens: Int64?
        public var topP: Double?
        public var seed: Int64?
        public var tools: [OpenAI.Tool]?
        public var text: OpenAI.CreateEvalResponsesRunDataSource.SamplingParams.Text?

        public init(
            reasoningEffort: OpenAI.CreateEvalResponsesRunDataSource.SamplingParams.ReasoningEffort? = nil,
            temperature: Double? = nil,
            maxCompletionTokens: Int64? = nil,
            topP: Double? = nil,
            seed: Int64? = nil,
            tools: [OpenAI.Tool]? = nil,
            text: OpenAI.CreateEvalResponsesRunDataSource.SamplingParams.Text? = nil
        ) {
            self.reasoningEffort = reasoningEffort
            self.temperature = temperature
            self.maxCompletionTokens = maxCompletionTokens
            self.topP = topP
            self.seed = seed
            self.tools = tools
            self.text = text
        }
    }
}

extension OpenAI.CreateEvalResponsesRunDataSource {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case evalJsonlFileContentSource(OpenAI.EvalJsonlFileContentSource)
        indirect case evalJsonlFileIdSource(OpenAI.EvalJsonlFileIdSource)
        indirect case evalResponsesSource(OpenAI.EvalResponsesSource)
        case other(JSON)
    }
}
