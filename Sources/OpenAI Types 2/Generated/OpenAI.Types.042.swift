public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpendLimitEmailNotificationChannelParams: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SpendLimitEmailNotificationChannelParams.TypeValue
        public var recipients: [String]?
        public var subjectPrefix: String?

        public init(recipients: [String]? = nil, subjectPrefix: String? = nil) {
            self.recipients = recipients
            self.subjectPrefix = subjectPrefix
            self.type = .email
        }

        private init(type: OpenAI.SpendLimitEmailNotificationChannelParams.TypeValue, recipients: [String]?, subjectPrefix: String?) {
            self.type = type
            self.recipients = recipients
            self.subjectPrefix = subjectPrefix
        }
    }
}

extension OpenAI.SpendLimitEmailNotificationChannelParams.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SpendLimitEmailNotificationChannelParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}
