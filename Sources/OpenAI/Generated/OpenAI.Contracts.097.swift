public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Organization {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SpendLimit: SpendLimit.Interface, Sendable {
        public protocol Interface {
            func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendLimitResource
            func update(_ request: OpenAI.API.Organization.SpendLimit.Request.Update) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendLimitResource
            func delete() async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendLimitDeletedResource
        }
    }
}

extension OpenAI.API.Organization.SpendLimit: HTTP.Interface {}

extension OpenAI.API.Organization.SpendLimit.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/spend_limit"
    }
}

extension OpenAI.API.Organization.SpendLimit.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/spend_limit"
        HTTP.Body.json(OpenAI.API.Organization.SpendLimit.Request.Update.self)
    }
}

extension OpenAI.API.Organization.SpendLimit.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/spend_limit"
    }
}

extension OpenAI.API.Organization.SpendLimit {
    public enum Request {}
}

extension OpenAI.API.Organization.SpendLimit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var thresholdAmount: Int64
        public var currency: String
        public var interval: String
        public var notificationChannel: OpenAI.SpendLimitEmailNotificationChannelParams?

        public init(thresholdAmount: Int64, currency: String, interval: String, notificationChannel: OpenAI.SpendLimitEmailNotificationChannelParams? = nil) {
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
            self.notificationChannel = notificationChannel
        }
    }
}
