public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInitialAssistantMessageItemParam: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: [OpenAI.LiveInitialAssistantMessageItemParam.Content]
        public var id: String?
        public var type: String?
        public var status: OpenAI.LiveInitialAssistantMessageItemParam.Status?

        public init(
            role: String,
            content: [OpenAI.LiveInitialAssistantMessageItemParam.Content],
            id: String? = nil,
            type: String? = nil,
            status: OpenAI.LiveInitialAssistantMessageItemParam.Status? = nil
        ) {
            self.role = role
            self.content = content
            self.id = id
            self.type = type
            self.status = status
        }
    }
}

extension OpenAI.LiveInitialAssistantMessageItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case incomplete
        case completed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "incomplete": .incomplete
                case "completed": .completed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .incomplete: "incomplete"
            case .completed: "completed"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.LiveInitialAssistantMessageItemParam {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case liveInitialTextContentPartParam(OpenAI.LiveInitialTextContentPartParam)
        indirect case liveInitialOutputTextContentPartParam(OpenAI.LiveInitialOutputTextContentPartParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("output_text") {
                        return .liveInitialOutputTextContentPartParam(try OpenAI.LiveInitialOutputTextContentPartParam.coder.parse(json: json))
                    }
                    if json.isObject && OpenAI.has(json, ["text"]) { return .liveInitialTextContentPartParam(try OpenAI.LiveInitialTextContentPartParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .liveInitialTextContentPartParam(let value): try OpenAI.LiveInitialTextContentPartParam.coder.json(value)
                    case .liveInitialOutputTextContentPartParam(let value): try OpenAI.LiveInitialOutputTextContentPartParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
