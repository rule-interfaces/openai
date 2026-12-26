public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrentTimeReminder: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CurrentTimeReminder.TypeValue
        public var id: String
        public var currentTime: String

        public init(id: String, currentTime: String) {
            self.id = id
            self.currentTime = currentTime
            self.type = .currentTimeReminder
        }

        private init(type: OpenAI.CurrentTimeReminder.TypeValue, id: String, currentTime: String) {
            self.type = type
            self.id = id
            self.currentTime = currentTime
        }
    }
}

extension OpenAI.CurrentTimeReminder.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CurrentTimeReminder {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case currentTimeReminder = "current_time_reminder"
    }
}
