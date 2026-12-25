public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubagentResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var sessionId: String
        public var parentAgentId: String
        public var status: OpenAI.SubagentResource.Status
        public var openedAt: Int64
        public var usage: OpenAI.TokenUsageResource?
        public var name: String?
        public var instructions: [OpenAI.AgentContentResource]?
        public var closedAt: Int64?

        public init(
            id: String,
            object: String,
            sessionId: String,
            parentAgentId: String,
            status: OpenAI.SubagentResource.Status,
            openedAt: Int64,
            usage: OpenAI.TokenUsageResource? = nil,
            name: String? = nil,
            instructions: [OpenAI.AgentContentResource]? = nil,
            closedAt: Int64? = nil
        ) {
            self.id = id
            self.object = object
            self.sessionId = sessionId
            self.parentAgentId = parentAgentId
            self.status = status
            self.openedAt = openedAt
            self.usage = usage
            self.name = name
            self.instructions = instructions
            self.closedAt = closedAt
        }
    }
}

extension OpenAI.SubagentResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case active
        case closed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "active": .active
                case "closed": .closed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .active: "active"
            case .closed: "closed"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionArtifactListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.SessionArtifactResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.SessionArtifactResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionArtifactResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var sessionId: String
        public var environmentId: String
        public var turnId: String
        public var path: String
        public var sizeBytes: Int64
        public var createdAt: Int64

        public init(id: String, object: String, sessionId: String, environmentId: String, turnId: String, path: String, sizeBytes: Int64, createdAt: Int64) {
            self.id = id
            self.object = object
            self.sessionId = sessionId
            self.environmentId = environmentId
            self.turnId = turnId
            self.path = path
            self.sizeBytes = sizeBytes
            self.createdAt = createdAt
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSessionArtifactResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}
