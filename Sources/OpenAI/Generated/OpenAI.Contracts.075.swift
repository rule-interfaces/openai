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

extension OpenAI.API.Organization {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SpendAlerts: SpendAlerts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAI.API.Organization.SpendAlerts.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlertListResource
            func create(_ request: OpenAI.API.Organization.SpendAlerts.Request.Create) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlert
            func get(alertId: String) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlert
            func update(alertId: String, _ request: OpenAI.API.Organization.SpendAlerts.Request.Update) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlert
            func delete(alertId: String) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlertDeletedResource
        }
    }
}

extension OpenAI.API.Organization.SpendAlerts: HTTP.Interface {}

extension OpenAI.API.Organization.SpendAlerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/spend_alerts"
        HTTP.Query.form(OpenAI.API.Organization.SpendAlerts.Request.ListQuery.self)
    }
}

extension OpenAI.API.Organization.SpendAlerts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/spend_alerts"
        HTTP.Body.json(OpenAI.API.Organization.SpendAlerts.Request.Create.self)
    }
}

extension OpenAI.API.Organization.SpendAlerts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/spend_alerts"
        \.alertId
    }
}

extension OpenAI.API.Organization.SpendAlerts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/spend_alerts"
        \.alertId
        HTTP.Body.json(OpenAI.API.Organization.SpendAlerts.Request.Update.self)
    }
}

extension OpenAI.API.Organization.SpendAlerts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/spend_alerts"
        \.alertId
    }
}

extension OpenAI.API.Organization.SpendAlerts {
    public enum Request {}
}

extension OpenAI.API.Organization.SpendAlerts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Organization.SpendAlerts.Request.ListQuery.Order?
        public var after: String?
        public var before: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Organization.SpendAlerts.Request.ListQuery.Order? = nil, after: String? = nil, before: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
        }
    }
}

extension OpenAI.API.Organization.SpendAlerts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var thresholdAmount: Int64
        public var currency: String
        public var interval: String
        public var notificationChannel: OpenAI.SpendAlertNotificationChannel

        public init(thresholdAmount: Int64, currency: String, interval: String, notificationChannel: OpenAI.SpendAlertNotificationChannel) {
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
            self.notificationChannel = notificationChannel
        }
    }
}

extension OpenAI.API.Organization.SpendAlerts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var thresholdAmount: Int64
        public var currency: String
        public var interval: String
        public var notificationChannel: OpenAI.SpendAlertNotificationChannel

        public init(thresholdAmount: Int64, currency: String, interval: String, notificationChannel: OpenAI.SpendAlertNotificationChannel) {
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
            self.notificationChannel = notificationChannel
        }
    }
}

extension OpenAI.API.Organization.SpendAlerts.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
