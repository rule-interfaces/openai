public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaOutputMessage: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var role: String
        public var content: [OpenAI.BetaOutputMessageContent]
        public var status: OpenAI.BetaOutputMessage.Status
        public var agent: OpenAI.BetaAgentTag?
        public var phase: OpenAI.BetaOutputMessage.Phase?

        public init(
            id: String,
            type: String,
            role: String,
            content: [OpenAI.BetaOutputMessageContent],
            status: OpenAI.BetaOutputMessage.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            phase: OpenAI.BetaOutputMessage.Phase? = nil
        ) {
            self.id = id
            self.type = type
            self.role = role
            self.content = content
            self.status = status
            self.agent = agent
            self.phase = phase
        }
    }
}

extension OpenAI.BetaOutputMessage {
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

extension OpenAI.BetaOutputMessage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case incomplete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "incomplete": .incomplete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}
