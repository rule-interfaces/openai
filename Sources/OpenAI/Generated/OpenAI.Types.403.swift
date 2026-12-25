public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionAllowedTools: Hashable, Sendable, JSON.Coded {
        public var mode: OpenAI.ChatCompletionAllowedTools.Mode
        public var tools: [JSON]

        public init(mode: OpenAI.ChatCompletionAllowedTools.Mode, tools: [JSON]) {
            self.mode = mode
            self.tools = tools
        }
    }
}

extension OpenAI.ChatCompletionAllowedTools {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case required
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "required": .required
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .required: "required"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionModerationResults: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var model: String
        public var results: [OpenAI.ModerationResultBody]

        public init(type: String, model: String, results: [OpenAI.ModerationResultBody]) {
            self.type = type
            self.model = model
            self.results = results
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionModerationError: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var code: String
        public var message: String

        public init(type: String, code: String, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI {
    public enum OutputMessageContent: Hashable, Sendable, JSON.Coded {
        indirect case outputTextContent(OpenAI.OutputTextContent)
        indirect case refusalContent(OpenAI.RefusalContent)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("output_text") { return .outputTextContent(try OpenAI.OutputTextContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("refusal") { return .refusalContent(try OpenAI.RefusalContent.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .outputTextContent(let value): try OpenAI.OutputTextContent.coder.json(value)
                    case .refusalContent(let value): try OpenAI.RefusalContent.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
