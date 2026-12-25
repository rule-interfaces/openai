public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningDeadlineItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var deadline: String
        public var reason: OpenAI.ReasoningDeadlineItemParam.Reason

        public init(type: String, id: String, deadline: String, reason: OpenAI.ReasoningDeadlineItemParam.Reason) {
            self.type = type
            self.id = id
            self.deadline = deadline
            self.reason = reason
        }
    }
}

extension OpenAI.ReasoningDeadlineItemParam {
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
    public struct CurrentTimeReminderItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var currentTime: String

        public init(type: String, id: String, currentTime: String) {
            self.type = type
            self.id = id
            self.currentTime = currentTime
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClockCallItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String

        public init(type: String, id: String, callId: String) {
            self.type = type
            self.id = id
            self.callId = callId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClockCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var output: String

        public init(type: String, id: String, callId: String, output: String) {
            self.type = type
            self.id = id
            self.callId = callId
            self.output = output
        }
    }
}
