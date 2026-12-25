public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaReasoningDeadline: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var deadline: String
        public var reason: OpenAI.BetaReasoningDeadline.Reason
        public var agent: OpenAI.BetaAgentTag?

        public init(type: String, id: String, deadline: String, reason: OpenAI.BetaReasoningDeadline.Reason, agent: OpenAI.BetaAgentTag? = nil) {
            self.type = type
            self.id = id
            self.deadline = deadline
            self.reason = reason
            self.agent = agent
        }
    }
}

extension OpenAI.BetaReasoningDeadline {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case activated
        case turnStart
        case updated
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "activated": .activated
                case "turn_start": .turnStart
                case "updated": .updated
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .activated: "activated"
            case .turnStart: "turn_start"
            case .updated: "updated"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCurrentTimeReminder: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var currentTime: String
        public var agent: OpenAI.BetaAgentTag?

        public init(type: String, id: String, currentTime: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.type = type
            self.id = id
            self.currentTime = currentTime
            self.agent = agent
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaClockCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var agent: OpenAI.BetaAgentTag?

        public init(type: String, id: String, callId: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.type = type
            self.id = id
            self.callId = callId
            self.agent = agent
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaClockCallOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var output: String
        public var agent: OpenAI.BetaAgentTag?

        public init(type: String, id: String, callId: String, output: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.type = type
            self.id = id
            self.callId = callId
            self.output = output
            self.agent = agent
        }
    }
}
