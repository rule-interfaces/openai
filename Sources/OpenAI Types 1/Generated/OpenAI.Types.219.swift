public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCurrentTimeReminderItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCurrentTimeReminderItemParam.TypeValue
        public var id: String
        public var currentTime: String

        public init(id: String, currentTime: String) {
            self.id = id
            self.currentTime = currentTime
            self.type = .currentTimeReminder
        }

        private init(type: OpenAI.BetaCurrentTimeReminderItemParam.TypeValue, id: String, currentTime: String) {
            self.type = type
            self.id = id
            self.currentTime = currentTime
        }
    }
}

extension OpenAI.BetaCurrentTimeReminderItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCurrentTimeReminderItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case currentTimeReminder = "current_time_reminder"
    }
}
