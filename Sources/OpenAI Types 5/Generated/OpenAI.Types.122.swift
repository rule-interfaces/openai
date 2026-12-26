public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaOutputMessage: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.BetaOutputMessage.TypeValue
        public let role: OpenAI.BetaOutputMessage.Role
        public var content: [OpenAI.BetaOutputMessageContent]
        public var status: OpenAI.BetaOutputMessage.Status
        public var agent: OpenAI.BetaAgentTag?
        public var phase: OpenAI.BetaOutputMessage.Phase?

        public init(id: String, content: [OpenAI.BetaOutputMessageContent], status: OpenAI.BetaOutputMessage.Status, agent: OpenAI.BetaAgentTag? = nil, phase: OpenAI.BetaOutputMessage.Phase? = nil) {
            self.id = id
            self.content = content
            self.status = status
            self.agent = agent
            self.phase = phase
            self.type = .message
            self.role = .assistant
        }

        private init(
            id: String,
            type: OpenAI.BetaOutputMessage.TypeValue,
            role: OpenAI.BetaOutputMessage.Role,
            content: [OpenAI.BetaOutputMessageContent],
            status: OpenAI.BetaOutputMessage.Status,
            agent: OpenAI.BetaAgentTag?,
            phase: OpenAI.BetaOutputMessage.Phase?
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

extension OpenAI.BetaOutputMessage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaOutputMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.BetaOutputMessage.Phase {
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

extension OpenAI.BetaOutputMessage.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaOutputMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.BetaOutputMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension OpenAI.BetaOutputMessage {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentary
        case finalAnswer
        case other(String)
    }
}

extension OpenAI.BetaOutputMessage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
