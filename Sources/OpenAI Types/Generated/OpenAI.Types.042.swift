public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationInvocationResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.AutomationInvocationResource.Object
        public var automationId: String
        public var createdAt: Int64
        public var source: OpenAI.AutomationInvocationSourceResource
        public var status: OpenAI.AutomationInvocationResource.Status
        public var scheduledAt: Int64?
        public var sessionId: String?
        public var skipReason: String?
        public var error: OpenAI.AutomationInvocationErrorResource?

        public init(
            id: String,
            automationId: String,
            createdAt: Int64,
            source: OpenAI.AutomationInvocationSourceResource,
            status: OpenAI.AutomationInvocationResource.Status,
            scheduledAt: Int64? = nil,
            sessionId: String? = nil,
            skipReason: String? = nil,
            error: OpenAI.AutomationInvocationErrorResource? = nil
        ) {
            self.id = id
            self.automationId = automationId
            self.createdAt = createdAt
            self.source = source
            self.status = status
            self.scheduledAt = scheduledAt
            self.sessionId = sessionId
            self.skipReason = skipReason
            self.error = error
            self.object = .agentAutomationInvocation
        }

        private init(
            id: String,
            object: OpenAI.AutomationInvocationResource.Object,
            automationId: String,
            createdAt: Int64,
            source: OpenAI.AutomationInvocationSourceResource,
            status: OpenAI.AutomationInvocationResource.Status,
            scheduledAt: Int64?,
            sessionId: String?,
            skipReason: String?,
            error: OpenAI.AutomationInvocationErrorResource?
        ) {
            self.id = id
            self.object = object
            self.automationId = automationId
            self.createdAt = createdAt
            self.source = source
            self.status = status
            self.scheduledAt = scheduledAt
            self.sessionId = sessionId
            self.skipReason = skipReason
            self.error = error
        }
    }
}

extension OpenAI.AutomationInvocationResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.AutomationInvocationResource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "completed": .completed
            case "failed": .failed
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .completed: "completed"
        case .failed: "failed"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension OpenAI.AutomationInvocationResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentAutomationInvocation = "agent.automation.invocation"
    }
}

extension OpenAI.AutomationInvocationResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case completed
        case failed
        case skipped
        case other(String)
    }
}
