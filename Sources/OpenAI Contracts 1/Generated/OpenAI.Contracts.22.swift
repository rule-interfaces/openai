public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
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
    public struct SpendAlerts: SpendAlerts.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: OpenAIContracts1.Organization.Projects.SpendAlerts.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlertListResource
            func create(projectId: String, _ request: OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlert
            func get(projectId: String, alertId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlert
            func update(projectId: String, alertId: String, _ request: OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Update) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlert
            func delete(projectId: String, alertId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlertDeletedResource
        }
    }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts: HTTP.Interface {}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "spend_alerts"
        HTTP.Query.form(OpenAIContracts1.Organization.Projects.SpendAlerts.Request.ListQuery.self)
    }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "spend_alerts"
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Create.self)
    }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "spend_alerts"
        \.alertId
    }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "spend_alerts"
        \.alertId
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Update.self)
    }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/projects"
        \.projectId
        "spend_alerts"
        \.alertId
    }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts1.Organization.Projects.SpendAlerts.Request.ListQuery.Order?
        public var after: String?
        public var before: String?

        public init(limit: Int64? = nil, order: OpenAIContracts1.Organization.Projects.SpendAlerts.Request.ListQuery.Order? = nil, after: String? = nil, before: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
        }
    }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var thresholdAmount: Int64
        public let currency: OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Create.Currency
        public let interval: OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Create.Interval
        public var notificationChannel: OpenAI.SpendAlertNotificationChannel

        public init(thresholdAmount: Int64, notificationChannel: OpenAI.SpendAlertNotificationChannel) {
            self.thresholdAmount = thresholdAmount
            self.notificationChannel = notificationChannel
            self.currency = .usd
            self.interval = .month
        }

        private init(
            thresholdAmount: Int64,
            currency: OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Create.Currency,
            interval: OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Create.Interval,
            notificationChannel: OpenAI.SpendAlertNotificationChannel
        ) {
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
            self.notificationChannel = notificationChannel
        }
    }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var thresholdAmount: Int64
        public let currency: OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Update.Currency
        public let interval: OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Update.Interval
        public var notificationChannel: OpenAI.SpendAlertNotificationChannel

        public init(thresholdAmount: Int64, notificationChannel: OpenAI.SpendAlertNotificationChannel) {
            self.thresholdAmount = thresholdAmount
            self.notificationChannel = notificationChannel
            self.currency = .usd
            self.interval = .month
        }

        private init(
            thresholdAmount: Int64,
            currency: OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Update.Currency,
            interval: OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Update.Interval,
            notificationChannel: OpenAI.SpendAlertNotificationChannel
        ) {
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
            self.notificationChannel = notificationChannel
        }
    }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Create.Currency {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Create.Interval {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Create {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd = "USD"
    }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Create {
    public enum Interval: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case month
    }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Update.Currency {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Update.Interval {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Update {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd = "USD"
    }
}

extension OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Update {
    public enum Interval: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case month
    }
}
