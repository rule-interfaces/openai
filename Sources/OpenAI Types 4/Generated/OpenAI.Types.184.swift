import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputAssistantMessage: Hashable, Sendable, JSON.Coded {
        public let role: OpenAI.DecisionInputAssistantMessage.Role
        public var content: OpenAI.DecisionInputAssistantContent
        @Absent(OpenAI.DecisionInputAssistantMessage.TypeValue.message)
        public let type: OpenAI.DecisionInputAssistantMessage.TypeValue
        public var phase: OpenAI.DecisionInputAssistantMessage.Phase?

        public init(content: OpenAI.DecisionInputAssistantContent, phase: OpenAI.DecisionInputAssistantMessage.Phase? = nil) {
            self.content = content
            self.phase = phase
            self.role = .assistant
            self.type = .message
        }

        private init(
            role: OpenAI.DecisionInputAssistantMessage.Role,
            content: OpenAI.DecisionInputAssistantContent,
            type: OpenAI.DecisionInputAssistantMessage.TypeValue,
            phase: OpenAI.DecisionInputAssistantMessage.Phase?
        ) {
            self.role = role
            self.content = content
            self.type = type
            self.phase = phase
        }
    }
}

extension OpenAI.DecisionInputAssistantMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputAssistantMessage.Phase {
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

extension OpenAI.DecisionInputAssistantMessage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputAssistantMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension OpenAI.DecisionInputAssistantMessage {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentary
        case finalAnswer
        case other(String)
    }
}

extension OpenAI.DecisionInputAssistantMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}
