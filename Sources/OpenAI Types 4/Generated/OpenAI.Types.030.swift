public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSpendAlert: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.ProjectSpendAlert.Object
        public var thresholdAmount: Int64
        public let currency: OpenAI.ProjectSpendAlert.Currency
        public let interval: OpenAI.ProjectSpendAlert.Interval
        public var notificationChannel: OpenAI.SpendAlertNotificationChannel

        public init(id: String, thresholdAmount: Int64, notificationChannel: OpenAI.SpendAlertNotificationChannel) {
            self.id = id
            self.thresholdAmount = thresholdAmount
            self.notificationChannel = notificationChannel
            self.object = .projectSpendAlert
            self.currency = .usd
            self.interval = .month
        }

        private init(
            id: String,
            object: OpenAI.ProjectSpendAlert.Object,
            thresholdAmount: Int64,
            currency: OpenAI.ProjectSpendAlert.Currency,
            interval: OpenAI.ProjectSpendAlert.Interval,
            notificationChannel: OpenAI.SpendAlertNotificationChannel
        ) {
            self.id = id
            self.object = object
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
            self.notificationChannel = notificationChannel
        }
    }
}

extension OpenAI.ProjectSpendAlert.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectSpendAlert.Currency {
    public var description: String { rawValue }
}

extension OpenAI.ProjectSpendAlert.Interval {
    public var description: String { rawValue }
}

extension OpenAI.ProjectSpendAlert {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectSpendAlert = "project.spend_alert"
    }
}

extension OpenAI.ProjectSpendAlert {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd = "USD"
    }
}

extension OpenAI.ProjectSpendAlert {
    public enum Interval: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case month
    }
}
