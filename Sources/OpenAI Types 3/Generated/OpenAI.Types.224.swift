import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInitialAssistantMessageItemParam: Hashable, Sendable, JSON.Coded {
        @Absent(OpenAI.LiveInitialAssistantMessageItemParam.TypeValue.message)
        public let type: OpenAI.LiveInitialAssistantMessageItemParam.TypeValue
        public let role: OpenAI.LiveInitialAssistantMessageItemParam.Role
        public var content: [OpenAI.LiveInitialAssistantMessageItemParam.Content]
        public var id: String?
        public var status: OpenAI.LiveInitialAssistantMessageItemParam.Status?

        public init(content: [OpenAI.LiveInitialAssistantMessageItemParam.Content], id: String? = nil, status: OpenAI.LiveInitialAssistantMessageItemParam.Status? = nil) {
            self.content = content
            self.id = id
            self.status = status
            self.type = .message
            self.role = .assistant
        }

        private init(
            type: OpenAI.LiveInitialAssistantMessageItemParam.TypeValue,
            role: OpenAI.LiveInitialAssistantMessageItemParam.Role,
            content: [OpenAI.LiveInitialAssistantMessageItemParam.Content],
            id: String?,
            status: OpenAI.LiveInitialAssistantMessageItemParam.Status?
        ) {
            self.type = type
            self.role = role
            self.content = content
            self.id = id
            self.status = status
        }
    }
}

extension OpenAI.LiveInitialAssistantMessageItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveInitialAssistantMessageItemParam.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "incomplete": .incomplete
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incomplete: "incomplete"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension OpenAI.LiveInitialAssistantMessageItemParam.Role {
    public var description: String { rawValue }
}

extension OpenAI.LiveInitialAssistantMessageItemParam.Content {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_text") { return .liveInitialOutputTextContentPartParam(try OpenAI.LiveInitialOutputTextContentPartParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .liveInitialTextContentPartParam(try OpenAI.LiveInitialTextContentPartParam.coder.parse(json: json)) }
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

extension OpenAI.LiveInitialAssistantMessageItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.LiveInitialAssistantMessageItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incomplete
        case completed
        case other(String)
    }
}

extension OpenAI.LiveInitialAssistantMessageItemParam {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension OpenAI.LiveInitialAssistantMessageItemParam {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case liveInitialTextContentPartParam(OpenAI.LiveInitialTextContentPartParam)
        indirect case liveInitialOutputTextContentPartParam(OpenAI.LiveInitialOutputTextContentPartParam)
        case other(JSON)
    }
}
