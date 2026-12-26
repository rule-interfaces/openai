public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum ChatCompletionToolChoiceOption: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenAI.ChatCompletionToolChoiceOption.Choice)
        indirect case chatCompletionAllowedToolsChoice(OpenAI.ChatCompletionAllowedToolsChoice)
        indirect case chatCompletionNamedToolChoice(OpenAI.ChatCompletionNamedToolChoice)
        indirect case chatCompletionNamedToolChoiceCustom(OpenAI.ChatCompletionNamedToolChoiceCustom)
        case other(JSON)
    }
}

extension OpenAI.ChatCompletionToolChoiceOption.Choice {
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

extension OpenAI.ChatCompletionToolChoiceOption {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("allowed_tools") { return .chatCompletionAllowedToolsChoice(try OpenAI.ChatCompletionAllowedToolsChoice.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function") { return .chatCompletionNamedToolChoice(try OpenAI.ChatCompletionNamedToolChoice.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .chatCompletionNamedToolChoiceCustom(try OpenAI.ChatCompletionNamedToolChoiceCustom.coder.parse(json: json)) }
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) { return .choice(try OpenAI.ChatCompletionToolChoiceOption.Choice.coder.parse(json: json)) }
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

extension OpenAI.ChatCompletionToolChoiceOption {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}
