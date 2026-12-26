public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailNotificationChannel: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EmailNotificationChannel.TypeValue
        public var recipients: [String]
        public var subjectPrefix: String?

        public init(recipients: [String], subjectPrefix: String? = nil) {
            self.recipients = recipients
            self.subjectPrefix = subjectPrefix
            self.type = .email
        }

        private init(type: OpenAI.EmailNotificationChannel.TypeValue, recipients: [String], subjectPrefix: String?) {
            self.type = type
            self.recipients = recipients
            self.subjectPrefix = subjectPrefix
        }
    }
}

extension OpenAI.EmailNotificationChannel.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EmailNotificationChannel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}
