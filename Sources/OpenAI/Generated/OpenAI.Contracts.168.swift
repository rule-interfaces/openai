import Coder_Macros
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

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebhookEndpoints: WebhookEndpoints.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAI.API.WebhookEndpoints.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointListResource
            func create(_ request: OpenAI.API.WebhookEndpoints.Request.Create) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointWithSecretResource
            func get(webhookEndpointId: String) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointBody
            func update(webhookEndpointId: String, _ request: OpenAI.API.WebhookEndpoints.Request.Update) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointBody
            func delete(webhookEndpointId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedWebhookEndpointResource
            func rotateSecret(webhookEndpointId: String, _ request: OpenAI.API.WebhookEndpoints.Request.RotateSecret) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointWithSecretResource
            func test(webhookEndpointId: String, _ request: OpenAI.API.WebhookEndpoints.Request.Test) async throws(OpenAI.Failure) -> OpenAI.WebhookEndpointTestResultResource
        }
    }
}

extension OpenAI.API.WebhookEndpoints: HTTP.Interface {}

extension OpenAI.API.WebhookEndpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/webhook_endpoints"
        HTTP.Query.form(OpenAI.API.WebhookEndpoints.Request.ListQuery.self)
    }
}

extension OpenAI.API.WebhookEndpoints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/webhook_endpoints"
        HTTP.Body.json(OpenAI.API.WebhookEndpoints.Request.Create.self)
    }
}

extension OpenAI.API.WebhookEndpoints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/webhook_endpoints"
        \.webhookEndpointId
    }
}

extension OpenAI.API.WebhookEndpoints.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/webhook_endpoints"
        \.webhookEndpointId
        HTTP.Body.json(OpenAI.API.WebhookEndpoints.Request.Update.self)
    }
}

extension OpenAI.API.WebhookEndpoints.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/webhook_endpoints"
        \.webhookEndpointId
    }
}

extension OpenAI.API.WebhookEndpoints.RotateSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/webhook_endpoints"
        \.webhookEndpointId
        "rotate_secret"
        HTTP.Body.json(OpenAI.API.WebhookEndpoints.Request.RotateSecret.self)
    }
}

extension OpenAI.API.WebhookEndpoints.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/webhook_endpoints"
        \.webhookEndpointId
        "test"
        HTTP.Body.json(OpenAI.API.WebhookEndpoints.Request.Test.self)
    }
}

extension OpenAI.API.WebhookEndpoints {
    public enum Request {}
}

extension OpenAI.API.WebhookEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?

        public init(limit: Int64? = nil, after: String? = nil) {
            self.limit = limit
            self.after = after
        }
    }
}

extension OpenAI.API.WebhookEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: String
        public var eventTypes: [OpenAI.API.WebhookEndpoints.Request.Create.EventTypes]

        public init(name: String, url: String, eventTypes: [OpenAI.API.WebhookEndpoints.Request.Create.EventTypes]) {
            self.name = name
            self.url = url
            self.eventTypes = eventTypes
        }
    }
}

extension OpenAI.API.WebhookEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var url: String?
        public var eventTypes: [OpenAI.API.WebhookEndpoints.Request.Update.EventTypes]?

        public init(name: String? = nil, url: String? = nil, eventTypes: [OpenAI.API.WebhookEndpoints.Request.Update.EventTypes]? = nil) {
            self.name = name
            self.url = url
            self.eventTypes = eventTypes
        }
    }
}

extension OpenAI.API.WebhookEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateSecret: Hashable, Sendable, JSON.Coded {
        @Named("keep_old_secret_active_for_24_hours")
        public var keepOldSecretActiveFor24Hours: Bool?

        public init(keepOldSecretActiveFor24Hours: Bool? = nil) {
            self.keepOldSecretActiveFor24Hours = keepOldSecretActiveFor24Hours
        }
    }
}

extension OpenAI.API.WebhookEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        public var eventType: OpenAI.API.WebhookEndpoints.Request.Test.EventType

        public init(eventType: OpenAI.API.WebhookEndpoints.Request.Test.EventType) {
            self.eventType = eventType
        }
    }
}

extension OpenAI.API.WebhookEndpoints.Request.Create {
    public enum EventTypes: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case healthAlertTriggered
        case healthAlertResolved
        case batchCompleted
        case batchFailed
        case batchExpired
        case batchCancelled
        case responseCompleted
        case responseFailed
        case responseCancelled
        case responseIncomplete
        case evalRunSucceeded
        case evalRunFailed
        case evalRunCanceled
        case fineTuningJobSucceeded
        case fineTuningJobFailed
        case fineTuningJobCancelled
        case realtimeCallIncoming
        case videoCompleted
        case videoFailed
        case agentEnvironmentReady
        case agentEnvironmentFailed
        case agentEnvironmentSuspended
        case agentEnvironmentExpired
        case agentFleetFinished
        case agentSessionCreated
        case agentSessionActionRequired
        case agentSessionAsyncActionRequested
        case agentSessionInProgress
        case agentSessionIdle
        case agentSessionFailed
        case safetyAlertCreated
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "health.alert.triggered": .healthAlertTriggered
                case "health.alert.resolved": .healthAlertResolved
                case "batch.completed": .batchCompleted
                case "batch.failed": .batchFailed
                case "batch.expired": .batchExpired
                case "batch.cancelled": .batchCancelled
                case "response.completed": .responseCompleted
                case "response.failed": .responseFailed
                case "response.cancelled": .responseCancelled
                case "response.incomplete": .responseIncomplete
                case "eval.run.succeeded": .evalRunSucceeded
                case "eval.run.failed": .evalRunFailed
                case "eval.run.canceled": .evalRunCanceled
                case "fine_tuning.job.succeeded": .fineTuningJobSucceeded
                case "fine_tuning.job.failed": .fineTuningJobFailed
                case "fine_tuning.job.cancelled": .fineTuningJobCancelled
                case "realtime.call.incoming": .realtimeCallIncoming
                case "video.completed": .videoCompleted
                case "video.failed": .videoFailed
                case "agent.environment.ready": .agentEnvironmentReady
                case "agent.environment.failed": .agentEnvironmentFailed
                case "agent.environment.suspended": .agentEnvironmentSuspended
                case "agent.environment.expired": .agentEnvironmentExpired
                case "agent.fleet.finished": .agentFleetFinished
                case "agent.session.created": .agentSessionCreated
                case "agent.session.action_required": .agentSessionActionRequired
                case "agent.session.async_action_requested": .agentSessionAsyncActionRequested
                case "agent.session.in_progress": .agentSessionInProgress
                case "agent.session.idle": .agentSessionIdle
                case "agent.session.failed": .agentSessionFailed
                case "safety.alert.created": .safetyAlertCreated
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .healthAlertTriggered: "health.alert.triggered"
            case .healthAlertResolved: "health.alert.resolved"
            case .batchCompleted: "batch.completed"
            case .batchFailed: "batch.failed"
            case .batchExpired: "batch.expired"
            case .batchCancelled: "batch.cancelled"
            case .responseCompleted: "response.completed"
            case .responseFailed: "response.failed"
            case .responseCancelled: "response.cancelled"
            case .responseIncomplete: "response.incomplete"
            case .evalRunSucceeded: "eval.run.succeeded"
            case .evalRunFailed: "eval.run.failed"
            case .evalRunCanceled: "eval.run.canceled"
            case .fineTuningJobSucceeded: "fine_tuning.job.succeeded"
            case .fineTuningJobFailed: "fine_tuning.job.failed"
            case .fineTuningJobCancelled: "fine_tuning.job.cancelled"
            case .realtimeCallIncoming: "realtime.call.incoming"
            case .videoCompleted: "video.completed"
            case .videoFailed: "video.failed"
            case .agentEnvironmentReady: "agent.environment.ready"
            case .agentEnvironmentFailed: "agent.environment.failed"
            case .agentEnvironmentSuspended: "agent.environment.suspended"
            case .agentEnvironmentExpired: "agent.environment.expired"
            case .agentFleetFinished: "agent.fleet.finished"
            case .agentSessionCreated: "agent.session.created"
            case .agentSessionActionRequired: "agent.session.action_required"
            case .agentSessionAsyncActionRequested: "agent.session.async_action_requested"
            case .agentSessionInProgress: "agent.session.in_progress"
            case .agentSessionIdle: "agent.session.idle"
            case .agentSessionFailed: "agent.session.failed"
            case .safetyAlertCreated: "safety.alert.created"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.WebhookEndpoints.Request.Update {
    public enum EventTypes: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case healthAlertTriggered
        case healthAlertResolved
        case batchCompleted
        case batchFailed
        case batchExpired
        case batchCancelled
        case responseCompleted
        case responseFailed
        case responseCancelled
        case responseIncomplete
        case evalRunSucceeded
        case evalRunFailed
        case evalRunCanceled
        case fineTuningJobSucceeded
        case fineTuningJobFailed
        case fineTuningJobCancelled
        case realtimeCallIncoming
        case videoCompleted
        case videoFailed
        case agentEnvironmentReady
        case agentEnvironmentFailed
        case agentEnvironmentSuspended
        case agentEnvironmentExpired
        case agentFleetFinished
        case agentSessionCreated
        case agentSessionActionRequired
        case agentSessionAsyncActionRequested
        case agentSessionInProgress
        case agentSessionIdle
        case agentSessionFailed
        case safetyAlertCreated
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "health.alert.triggered": .healthAlertTriggered
                case "health.alert.resolved": .healthAlertResolved
                case "batch.completed": .batchCompleted
                case "batch.failed": .batchFailed
                case "batch.expired": .batchExpired
                case "batch.cancelled": .batchCancelled
                case "response.completed": .responseCompleted
                case "response.failed": .responseFailed
                case "response.cancelled": .responseCancelled
                case "response.incomplete": .responseIncomplete
                case "eval.run.succeeded": .evalRunSucceeded
                case "eval.run.failed": .evalRunFailed
                case "eval.run.canceled": .evalRunCanceled
                case "fine_tuning.job.succeeded": .fineTuningJobSucceeded
                case "fine_tuning.job.failed": .fineTuningJobFailed
                case "fine_tuning.job.cancelled": .fineTuningJobCancelled
                case "realtime.call.incoming": .realtimeCallIncoming
                case "video.completed": .videoCompleted
                case "video.failed": .videoFailed
                case "agent.environment.ready": .agentEnvironmentReady
                case "agent.environment.failed": .agentEnvironmentFailed
                case "agent.environment.suspended": .agentEnvironmentSuspended
                case "agent.environment.expired": .agentEnvironmentExpired
                case "agent.fleet.finished": .agentFleetFinished
                case "agent.session.created": .agentSessionCreated
                case "agent.session.action_required": .agentSessionActionRequired
                case "agent.session.async_action_requested": .agentSessionAsyncActionRequested
                case "agent.session.in_progress": .agentSessionInProgress
                case "agent.session.idle": .agentSessionIdle
                case "agent.session.failed": .agentSessionFailed
                case "safety.alert.created": .safetyAlertCreated
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .healthAlertTriggered: "health.alert.triggered"
            case .healthAlertResolved: "health.alert.resolved"
            case .batchCompleted: "batch.completed"
            case .batchFailed: "batch.failed"
            case .batchExpired: "batch.expired"
            case .batchCancelled: "batch.cancelled"
            case .responseCompleted: "response.completed"
            case .responseFailed: "response.failed"
            case .responseCancelled: "response.cancelled"
            case .responseIncomplete: "response.incomplete"
            case .evalRunSucceeded: "eval.run.succeeded"
            case .evalRunFailed: "eval.run.failed"
            case .evalRunCanceled: "eval.run.canceled"
            case .fineTuningJobSucceeded: "fine_tuning.job.succeeded"
            case .fineTuningJobFailed: "fine_tuning.job.failed"
            case .fineTuningJobCancelled: "fine_tuning.job.cancelled"
            case .realtimeCallIncoming: "realtime.call.incoming"
            case .videoCompleted: "video.completed"
            case .videoFailed: "video.failed"
            case .agentEnvironmentReady: "agent.environment.ready"
            case .agentEnvironmentFailed: "agent.environment.failed"
            case .agentEnvironmentSuspended: "agent.environment.suspended"
            case .agentEnvironmentExpired: "agent.environment.expired"
            case .agentFleetFinished: "agent.fleet.finished"
            case .agentSessionCreated: "agent.session.created"
            case .agentSessionActionRequired: "agent.session.action_required"
            case .agentSessionAsyncActionRequested: "agent.session.async_action_requested"
            case .agentSessionInProgress: "agent.session.in_progress"
            case .agentSessionIdle: "agent.session.idle"
            case .agentSessionFailed: "agent.session.failed"
            case .safetyAlertCreated: "safety.alert.created"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.WebhookEndpoints.Request.Test {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case healthAlertTriggered
        case healthAlertResolved
        case batchCompleted
        case batchFailed
        case batchExpired
        case batchCancelled
        case responseCompleted
        case responseFailed
        case responseCancelled
        case responseIncomplete
        case evalRunSucceeded
        case evalRunFailed
        case evalRunCanceled
        case fineTuningJobSucceeded
        case fineTuningJobFailed
        case fineTuningJobCancelled
        case realtimeCallIncoming
        case videoCompleted
        case videoFailed
        case agentEnvironmentReady
        case agentEnvironmentFailed
        case agentEnvironmentSuspended
        case agentEnvironmentExpired
        case agentFleetFinished
        case agentSessionCreated
        case agentSessionActionRequired
        case agentSessionAsyncActionRequested
        case agentSessionInProgress
        case agentSessionIdle
        case agentSessionFailed
        case safetyAlertCreated
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "health.alert.triggered": .healthAlertTriggered
                case "health.alert.resolved": .healthAlertResolved
                case "batch.completed": .batchCompleted
                case "batch.failed": .batchFailed
                case "batch.expired": .batchExpired
                case "batch.cancelled": .batchCancelled
                case "response.completed": .responseCompleted
                case "response.failed": .responseFailed
                case "response.cancelled": .responseCancelled
                case "response.incomplete": .responseIncomplete
                case "eval.run.succeeded": .evalRunSucceeded
                case "eval.run.failed": .evalRunFailed
                case "eval.run.canceled": .evalRunCanceled
                case "fine_tuning.job.succeeded": .fineTuningJobSucceeded
                case "fine_tuning.job.failed": .fineTuningJobFailed
                case "fine_tuning.job.cancelled": .fineTuningJobCancelled
                case "realtime.call.incoming": .realtimeCallIncoming
                case "video.completed": .videoCompleted
                case "video.failed": .videoFailed
                case "agent.environment.ready": .agentEnvironmentReady
                case "agent.environment.failed": .agentEnvironmentFailed
                case "agent.environment.suspended": .agentEnvironmentSuspended
                case "agent.environment.expired": .agentEnvironmentExpired
                case "agent.fleet.finished": .agentFleetFinished
                case "agent.session.created": .agentSessionCreated
                case "agent.session.action_required": .agentSessionActionRequired
                case "agent.session.async_action_requested": .agentSessionAsyncActionRequested
                case "agent.session.in_progress": .agentSessionInProgress
                case "agent.session.idle": .agentSessionIdle
                case "agent.session.failed": .agentSessionFailed
                case "safety.alert.created": .safetyAlertCreated
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .healthAlertTriggered: "health.alert.triggered"
            case .healthAlertResolved: "health.alert.resolved"
            case .batchCompleted: "batch.completed"
            case .batchFailed: "batch.failed"
            case .batchExpired: "batch.expired"
            case .batchCancelled: "batch.cancelled"
            case .responseCompleted: "response.completed"
            case .responseFailed: "response.failed"
            case .responseCancelled: "response.cancelled"
            case .responseIncomplete: "response.incomplete"
            case .evalRunSucceeded: "eval.run.succeeded"
            case .evalRunFailed: "eval.run.failed"
            case .evalRunCanceled: "eval.run.canceled"
            case .fineTuningJobSucceeded: "fine_tuning.job.succeeded"
            case .fineTuningJobFailed: "fine_tuning.job.failed"
            case .fineTuningJobCancelled: "fine_tuning.job.cancelled"
            case .realtimeCallIncoming: "realtime.call.incoming"
            case .videoCompleted: "video.completed"
            case .videoFailed: "video.failed"
            case .agentEnvironmentReady: "agent.environment.ready"
            case .agentEnvironmentFailed: "agent.environment.failed"
            case .agentEnvironmentSuspended: "agent.environment.suspended"
            case .agentEnvironmentExpired: "agent.environment.expired"
            case .agentFleetFinished: "agent.fleet.finished"
            case .agentSessionCreated: "agent.session.created"
            case .agentSessionActionRequired: "agent.session.action_required"
            case .agentSessionAsyncActionRequested: "agent.session.async_action_requested"
            case .agentSessionInProgress: "agent.session.in_progress"
            case .agentSessionIdle: "agent.session.idle"
            case .agentSessionFailed: "agent.session.failed"
            case .safetyAlertCreated: "safety.alert.created"
            case .other(let value): value
            }
        }
    }
}
