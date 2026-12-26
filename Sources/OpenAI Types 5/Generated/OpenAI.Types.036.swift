public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurnResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.TurnResource.Object
        public var sessionId: String
        public var agentId: String
        public var status: OpenAI.TurnResource.Status
        public var createdAt: Int64
        public var promptCacheOptions: OpenAI.PromptCacheOptionsResource?
        public var subagentId: String?
        public var startedAt: Int64?
        public var completedAt: Int64?
        public var error: OpenAI.SessionTurnErrorResource?
        public var usage: OpenAI.TokenUsageResource?

        public init(
            id: String,
            sessionId: String,
            agentId: String,
            status: OpenAI.TurnResource.Status,
            createdAt: Int64,
            promptCacheOptions: OpenAI.PromptCacheOptionsResource? = nil,
            subagentId: String? = nil,
            startedAt: Int64? = nil,
            completedAt: Int64? = nil,
            error: OpenAI.SessionTurnErrorResource? = nil,
            usage: OpenAI.TokenUsageResource? = nil
        ) {
            self.id = id
            self.sessionId = sessionId
            self.agentId = agentId
            self.status = status
            self.createdAt = createdAt
            self.promptCacheOptions = promptCacheOptions
            self.subagentId = subagentId
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.error = error
            self.usage = usage
            self.object = .agentSessionTurn
        }

        private init(
            id: String,
            object: OpenAI.TurnResource.Object,
            sessionId: String,
            agentId: String,
            status: OpenAI.TurnResource.Status,
            createdAt: Int64,
            promptCacheOptions: OpenAI.PromptCacheOptionsResource?,
            subagentId: String?,
            startedAt: Int64?,
            completedAt: Int64?,
            error: OpenAI.SessionTurnErrorResource?,
            usage: OpenAI.TokenUsageResource?
        ) {
            self.id = id
            self.object = object
            self.sessionId = sessionId
            self.agentId = agentId
            self.status = status
            self.createdAt = createdAt
            self.promptCacheOptions = promptCacheOptions
            self.subagentId = subagentId
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.error = error
            self.usage = usage
        }
    }
}

extension OpenAI.TurnResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.TurnResource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "in_progress": .inProgress
            case "waiting": .waiting
            case "completed": .completed
            case "failed": .failed
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .inProgress: "in_progress"
        case .waiting: "waiting"
        case .completed: "completed"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension OpenAI.TurnResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionTurn = "agent.session.turn"
    }
}

extension OpenAI.TurnResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case inProgress
        case waiting
        case completed
        case failed
        case cancelled
        case other(String)
    }
}
