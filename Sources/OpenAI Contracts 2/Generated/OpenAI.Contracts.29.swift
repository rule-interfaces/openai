public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAIContracts2.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SpendLimit: SpendLimit.Interface, Sendable {
        public protocol Interface {
            func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendLimitResource
            func update(_ request: OpenAIContracts2.Organization.SpendLimit.Request.Update) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendLimitResource
            func delete() async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendLimitDeletedResource
        }
    }
}

extension OpenAIContracts2.Organization.SpendLimit: HTTP.Interface {}

extension OpenAIContracts2.Organization.SpendLimit.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/spend_limit"
    }
}

extension OpenAIContracts2.Organization.SpendLimit.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/spend_limit"
        HTTP.Body.json(OpenAIContracts2.Organization.SpendLimit.Request.Update.self)
    }
}

extension OpenAIContracts2.Organization.SpendLimit.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/spend_limit"
    }
}

extension OpenAIContracts2.Organization.SpendLimit {
    public enum Request {}
}

extension OpenAIContracts2.Organization.SpendLimit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var thresholdAmount: Int64
        public let currency: OpenAIContracts2.Organization.SpendLimit.Request.Update.Currency
        public let interval: OpenAIContracts2.Organization.SpendLimit.Request.Update.Interval
        public var notificationChannel: OpenAI.SpendLimitEmailNotificationChannelParams?

        public init(thresholdAmount: Int64, notificationChannel: OpenAI.SpendLimitEmailNotificationChannelParams? = nil) {
            self.thresholdAmount = thresholdAmount
            self.notificationChannel = notificationChannel
            self.currency = .usd
            self.interval = .month
        }

        private init(
            thresholdAmount: Int64,
            currency: OpenAIContracts2.Organization.SpendLimit.Request.Update.Currency,
            interval: OpenAIContracts2.Organization.SpendLimit.Request.Update.Interval,
            notificationChannel: OpenAI.SpendLimitEmailNotificationChannelParams?
        ) {
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
            self.notificationChannel = notificationChannel
        }
    }
}

extension OpenAIContracts2.Organization.SpendLimit.Request.Update.Currency {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Organization.SpendLimit.Request.Update.Interval {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Organization.SpendLimit.Request.Update {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd = "USD"
    }
}

extension OpenAIContracts2.Organization.SpendLimit.Request.Update {
    public enum Interval: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case month
    }
}
