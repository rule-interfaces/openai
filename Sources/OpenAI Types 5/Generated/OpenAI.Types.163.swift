import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionMessageParamAssistant: Hashable, Sendable, JSON.Coded {
        public let role: OpenAI.SessionMessageParamAssistant.Role
        @Absent(OpenAI.SessionMessageParamAssistant.TypeValue.message)
        public let type: OpenAI.SessionMessageParamAssistant.TypeValue
        public var content: OpenAI.AssistantTextParam
        public var phase: OpenAI.SessionMessageParamAssistant.Phase?

        public init(content: OpenAI.AssistantTextParam, phase: OpenAI.SessionMessageParamAssistant.Phase? = nil) {
            self.content = content
            self.phase = phase
            self.role = .assistant
            self.type = .message
        }

        private init(
            role: OpenAI.SessionMessageParamAssistant.Role,
            type: OpenAI.SessionMessageParamAssistant.TypeValue,
            content: OpenAI.AssistantTextParam,
            phase: OpenAI.SessionMessageParamAssistant.Phase?
        ) {
            self.role = role
            self.type = type
            self.content = content
            self.phase = phase
        }
    }
}

extension OpenAI.SessionMessageParamAssistant.Role {
    public var description: String { rawValue }
}

extension OpenAI.SessionMessageParamAssistant.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionMessageParamAssistant.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "commentary": .commentary
            case "final_answer": .finalAnswer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commentary: "commentary"
        case .finalAnswer: "final_answer"
        case .other(let value): value
        }
    }
}

extension OpenAI.SessionMessageParamAssistant {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension OpenAI.SessionMessageParamAssistant {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.SessionMessageParamAssistant {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentary
        case finalAnswer
        case other(String)
    }
}
