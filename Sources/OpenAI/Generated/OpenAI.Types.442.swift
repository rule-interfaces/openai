public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputDeveloperMessage: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: OpenAI.DecisionInputDeveloperContent
        public var type: String?

        public init(role: String, content: OpenAI.DecisionInputDeveloperContent, type: String? = nil) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputSystemMessage: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: OpenAI.DecisionInputDeveloperContent
        public var type: String?

        public init(role: String, content: OpenAI.DecisionInputDeveloperContent, type: String? = nil) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputAssistantMessage: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: OpenAI.DecisionInputAssistantContent
        public var phase: OpenAI.DecisionInputAssistantMessage.Phase?
        public var type: String?

        public init(role: String, content: OpenAI.DecisionInputAssistantContent, phase: OpenAI.DecisionInputAssistantMessage.Phase? = nil, type: String? = nil) {
            self.role = role
            self.content = content
            self.phase = phase
            self.type = type
        }
    }
}

extension OpenAI.DecisionInputAssistantMessage {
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
