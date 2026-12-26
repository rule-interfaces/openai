public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationSpendAlert: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.OrganizationSpendAlert.Object
        public var thresholdAmount: Int64
        public let currency: OpenAI.OrganizationSpendAlert.Currency
        public let interval: OpenAI.OrganizationSpendAlert.Interval
        public var notificationChannel: OpenAI.SpendAlertNotificationChannel

        public init(id: String, thresholdAmount: Int64, notificationChannel: OpenAI.SpendAlertNotificationChannel) {
            self.id = id
            self.thresholdAmount = thresholdAmount
            self.notificationChannel = notificationChannel
            self.object = .organizationSpendAlert
            self.currency = .usd
            self.interval = .month
        }

        private init(
            id: String,
            object: OpenAI.OrganizationSpendAlert.Object,
            thresholdAmount: Int64,
            currency: OpenAI.OrganizationSpendAlert.Currency,
            interval: OpenAI.OrganizationSpendAlert.Interval,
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

extension OpenAI.OrganizationSpendAlert.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationSpendAlert.Currency {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationSpendAlert.Interval {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationSpendAlert {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationSpendAlert = "organization.spend_alert"
    }
}

extension OpenAI.OrganizationSpendAlert {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd = "USD"
    }
}

extension OpenAI.OrganizationSpendAlert {
    public enum Interval: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case month
    }
}
