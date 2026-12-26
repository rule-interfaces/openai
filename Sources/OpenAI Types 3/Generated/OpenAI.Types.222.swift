import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInitialDeveloperMessageItemParam: Hashable, Sendable, JSON.Coded {
        @Absent(OpenAI.LiveInitialDeveloperMessageItemParam.TypeValue.message)
        public let type: OpenAI.LiveInitialDeveloperMessageItemParam.TypeValue
        public let role: OpenAI.LiveInitialDeveloperMessageItemParam.Role
        public var content: [OpenAI.LiveInitialInputTextContentPartParam]
        public var id: String?
        public var status: OpenAI.LiveInitialDeveloperMessageItemParam.Status?

        public init(content: [OpenAI.LiveInitialInputTextContentPartParam], id: String? = nil, status: OpenAI.LiveInitialDeveloperMessageItemParam.Status? = nil) {
            self.content = content
            self.id = id
            self.status = status
            self.type = .message
            self.role = .developer
        }

        private init(
            type: OpenAI.LiveInitialDeveloperMessageItemParam.TypeValue,
            role: OpenAI.LiveInitialDeveloperMessageItemParam.Role,
            content: [OpenAI.LiveInitialInputTextContentPartParam],
            id: String?,
            status: OpenAI.LiveInitialDeveloperMessageItemParam.Status?
        ) {
            self.type = type
            self.role = role
            self.content = content
            self.id = id
            self.status = status
        }
    }
}

extension OpenAI.LiveInitialDeveloperMessageItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveInitialDeveloperMessageItemParam.Status {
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

extension OpenAI.LiveInitialDeveloperMessageItemParam.Role {
    public var description: String { rawValue }
}

extension OpenAI.LiveInitialDeveloperMessageItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.LiveInitialDeveloperMessageItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incomplete
        case completed
        case other(String)
    }
}

extension OpenAI.LiveInitialDeveloperMessageItemParam {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case developer
    }
}
