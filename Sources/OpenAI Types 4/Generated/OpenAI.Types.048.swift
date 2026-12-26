public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationSpendLimitResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.OrganizationSpendLimitResource.Object
        public var thresholdAmount: Int64
        public var currency: OpenAI.SpendLimitCurrency
        public var interval: OpenAI.SpendLimitInterval
        public var enforcement: OpenAI.SpendLimitEnforcement
        public var notificationChannel: OpenAI.EmailNotificationChannel

        public init(
            thresholdAmount: Int64,
            currency: OpenAI.SpendLimitCurrency,
            interval: OpenAI.SpendLimitInterval,
            enforcement: OpenAI.SpendLimitEnforcement,
            notificationChannel: OpenAI.EmailNotificationChannel
        ) {
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
            self.enforcement = enforcement
            self.notificationChannel = notificationChannel
            self.object = .organizationSpendLimit
        }

        private init(
            object: OpenAI.OrganizationSpendLimitResource.Object,
            thresholdAmount: Int64,
            currency: OpenAI.SpendLimitCurrency,
            interval: OpenAI.SpendLimitInterval,
            enforcement: OpenAI.SpendLimitEnforcement,
            notificationChannel: OpenAI.EmailNotificationChannel
        ) {
            self.object = object
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
            self.enforcement = enforcement
            self.notificationChannel = notificationChannel
        }
    }
}

extension OpenAI.OrganizationSpendLimitResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.OrganizationSpendLimitResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationSpendLimit = "organization.spend_limit"
    }
}
