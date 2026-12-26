import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInitialUserMessageItemParam: Hashable, Sendable, JSON.Coded {
        @Absent(OpenAI.LiveInitialUserMessageItemParam.TypeValue.message)
        public let type: OpenAI.LiveInitialUserMessageItemParam.TypeValue
        public let role: OpenAI.LiveInitialUserMessageItemParam.Role
        public var content: [OpenAI.LiveInitialInputTextContentPartParam]
        public var id: String?
        public var status: OpenAI.LiveInitialUserMessageItemParam.Status?

        public init(content: [OpenAI.LiveInitialInputTextContentPartParam], id: String? = nil, status: OpenAI.LiveInitialUserMessageItemParam.Status? = nil) {
            self.content = content
            self.id = id
            self.status = status
            self.type = .message
            self.role = .user
        }

        private init(
            type: OpenAI.LiveInitialUserMessageItemParam.TypeValue,
            role: OpenAI.LiveInitialUserMessageItemParam.Role,
            content: [OpenAI.LiveInitialInputTextContentPartParam],
            id: String?,
            status: OpenAI.LiveInitialUserMessageItemParam.Status?
        ) {
            self.type = type
            self.role = role
            self.content = content
            self.id = id
            self.status = status
        }
    }
}

extension OpenAI.LiveInitialUserMessageItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveInitialUserMessageItemParam.Status {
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

extension OpenAI.LiveInitialUserMessageItemParam.Role {
    public var description: String { rawValue }
}

extension OpenAI.LiveInitialUserMessageItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.LiveInitialUserMessageItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incomplete
        case completed
        case other(String)
    }
}

extension OpenAI.LiveInitialUserMessageItemParam {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
