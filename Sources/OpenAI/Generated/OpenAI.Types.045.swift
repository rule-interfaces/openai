public import JSON
public import JSON_Macros

extension OpenAI {
    public enum ChatCompletionToolChoiceOption: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenAI.ChatCompletionToolChoiceOption.Choice)
        indirect case chatCompletionAllowedToolsChoice(OpenAI.ChatCompletionAllowedToolsChoice)
        indirect case chatCompletionNamedToolChoice(OpenAI.ChatCompletionNamedToolChoice)
        indirect case chatCompletionNamedToolChoiceCustom(OpenAI.ChatCompletionNamedToolChoiceCustom)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("allowed_tools") { return .chatCompletionAllowedToolsChoice(try OpenAI.ChatCompletionAllowedToolsChoice.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("function") { return .chatCompletionNamedToolChoice(try OpenAI.ChatCompletionNamedToolChoice.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom") { return .chatCompletionNamedToolChoiceCustom(try OpenAI.ChatCompletionNamedToolChoiceCustom.coder.parse(json: json)) }
                    if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                        return .choice(try OpenAI.ChatCompletionToolChoiceOption.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try OpenAI.ChatCompletionToolChoiceOption.Choice.coder.json(value)
                    case .chatCompletionAllowedToolsChoice(let value): try OpenAI.ChatCompletionAllowedToolsChoice.coder.json(value)
                    case .chatCompletionNamedToolChoice(let value): try OpenAI.ChatCompletionNamedToolChoice.coder.json(value)
                    case .chatCompletionNamedToolChoiceCustom(let value): try OpenAI.ChatCompletionNamedToolChoiceCustom.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.ChatCompletionToolChoiceOption {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case auto
        case required
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "auto": .auto
                case "required": .required
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .auto: "auto"
            case .required: "required"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionFunctionCallOption: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionFunctions: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var parameters: JSON?

        public init(name: String, description: String? = nil, parameters: JSON? = nil) {
            self.name = name
            self.description = description
            self.parameters = parameters
        }
    }
}
