public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCurrentTimeReminder: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCurrentTimeReminder.TypeValue
        public var id: String
        public var currentTime: String
        public var agent: OpenAI.BetaAgentTag?

        public init(id: String, currentTime: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.id = id
            self.currentTime = currentTime
            self.agent = agent
            self.type = .currentTimeReminder
        }

        private init(type: OpenAI.BetaCurrentTimeReminder.TypeValue, id: String, currentTime: String, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.id = id
            self.currentTime = currentTime
            self.agent = agent
        }
    }
}

extension OpenAI.BetaCurrentTimeReminder.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCurrentTimeReminder {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case currentTimeReminder = "current_time_reminder"
    }
}
