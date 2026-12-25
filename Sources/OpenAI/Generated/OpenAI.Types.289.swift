public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunToolCallObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var function: OpenAI.RunToolCallObject.Function

        public init(id: String, type: String, function: OpenAI.RunToolCallObject.Function) {
            self.id = id
            self.type = type
            self.function = function
        }
    }
}

extension OpenAI.RunToolCallObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var arguments: String

        public init(name: String, arguments: String) {
            self.name = name
            self.arguments = arguments
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TruncationObject: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.TruncationObject.TypeValue
        public var lastMessages: Int64?

        public init(type: OpenAI.TruncationObject.TypeValue, lastMessages: Int64? = nil) {
            self.type = type
            self.lastMessages = lastMessages
        }
    }
}

extension OpenAI.TruncationObject {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case lastMessages
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "last_messages": .lastMessages
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .lastMessages: "last_messages"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    public enum AssistantsApiToolChoiceOption: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenAI.AssistantsApiToolChoiceOption.Choice)
        indirect case assistantsNamedToolChoice(OpenAI.AssistantsNamedToolChoice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && OpenAI.has(json, ["type"]) { return .assistantsNamedToolChoice(try OpenAI.AssistantsNamedToolChoice.coder.parse(json: json)) }
                    if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                        return .choice(try OpenAI.AssistantsApiToolChoiceOption.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try OpenAI.AssistantsApiToolChoiceOption.Choice.coder.json(value)
                    case .assistantsNamedToolChoice(let value): try OpenAI.AssistantsNamedToolChoice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.AssistantsApiToolChoiceOption {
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
