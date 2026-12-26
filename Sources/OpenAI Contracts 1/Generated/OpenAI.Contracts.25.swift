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

extension OpenAIContracts1.Organization.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SpendLimit: SpendLimit.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendLimitResource
            func update(projectId: String, _ request: OpenAIContracts1.Organization.Projects.SpendLimit.Request.Update) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendLimitResource
            func delete(projectId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendLimitDeletedResource
        }
    }
}

extension OpenAIContracts1.Organization.Projects.SpendLimit: HTTP.Interface {}

extension OpenAIContracts1.Organization.Projects.SpendLimit.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "spend_limit"
    }
}

extension OpenAIContracts1.Organization.Projects.SpendLimit.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "spend_limit"
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.SpendLimit.Request.Update.self)
    }
}

extension OpenAIContracts1.Organization.Projects.SpendLimit.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/projects"
        \.projectId
        "spend_limit"
    }
}

extension OpenAIContracts1.Organization.Projects.SpendLimit {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Projects.SpendLimit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var thresholdAmount: Int64
        public let currency: OpenAIContracts1.Organization.Projects.SpendLimit.Request.Update.Currency
        public let interval: OpenAIContracts1.Organization.Projects.SpendLimit.Request.Update.Interval
        public var notificationChannel: OpenAI.SpendLimitEmailNotificationChannelParams?

        public init(thresholdAmount: Int64, notificationChannel: OpenAI.SpendLimitEmailNotificationChannelParams? = nil) {
            self.thresholdAmount = thresholdAmount
            self.notificationChannel = notificationChannel
            self.currency = .usd
            self.interval = .month
        }

        private init(
            thresholdAmount: Int64,
            currency: OpenAIContracts1.Organization.Projects.SpendLimit.Request.Update.Currency,
            interval: OpenAIContracts1.Organization.Projects.SpendLimit.Request.Update.Interval,
            notificationChannel: OpenAI.SpendLimitEmailNotificationChannelParams?
        ) {
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
            self.notificationChannel = notificationChannel
        }
    }
}

extension OpenAIContracts1.Organization.Projects.SpendLimit.Request.Update.Currency {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Projects.SpendLimit.Request.Update.Interval {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Projects.SpendLimit.Request.Update {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd = "USD"
    }
}

extension OpenAIContracts1.Organization.Projects.SpendLimit.Request.Update {
    public enum Interval: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case month
    }
}
