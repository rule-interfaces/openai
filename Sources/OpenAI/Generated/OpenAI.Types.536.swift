public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionMessageParamDeveloper: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: OpenAI.SessionTextParam
        public var type: String?

        public init(role: String, content: OpenAI.SessionTextParam, type: String? = nil) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionMessageParamAssistant: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: OpenAI.AssistantTextParam
        public var type: String?
        public var phase: OpenAI.SessionMessageParamAssistant.Phase?

        public init(role: String, content: OpenAI.AssistantTextParam, type: String? = nil, phase: OpenAI.SessionMessageParamAssistant.Phase? = nil) {
            self.role = role
            self.content = content
            self.type = type
            self.phase = phase
        }
    }
}

extension OpenAI.SessionMessageParamAssistant {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case commentary
        case finalAnswer
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "commentary": .commentary
                case "final_answer": .finalAnswer
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .commentary: "commentary"
            case .finalAnswer: "final_answer"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    public enum InputContentResource: Hashable, Sendable, JSON.Coded {
        indirect case inputContentResourceInputText(OpenAI.InputContentResourceInputText)
        indirect case inputContentResourceInputImage(OpenAI.InputContentResourceInputImage)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .inputContentResourceInputText(try OpenAI.InputContentResourceInputText.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .inputContentResourceInputImage(try OpenAI.InputContentResourceInputImage.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .inputContentResourceInputText(let value): try OpenAI.InputContentResourceInputText.coder.json(value)
                    case .inputContentResourceInputImage(let value): try OpenAI.InputContentResourceInputImage.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
