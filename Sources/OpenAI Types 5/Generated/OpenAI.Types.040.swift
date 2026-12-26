public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubagentResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.SubagentResource.Object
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
            self.sessionId = sessionId
            self.parentAgentId = parentAgentId
            self.status = status
            self.openedAt = openedAt
            self.usage = usage
            self.name = name
            self.instructions = instructions
            self.closedAt = closedAt
            self.object = .agentSessionSubagent
        }

        private init(
            id: String,
            object: OpenAI.SubagentResource.Object,
            sessionId: String,
            parentAgentId: String,
            status: OpenAI.SubagentResource.Status,
            openedAt: Int64,
            usage: OpenAI.TokenUsageResource?,
            name: String?,
            instructions: [OpenAI.AgentContentResource]?,
            closedAt: Int64?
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

extension OpenAI.SubagentResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.SubagentResource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension OpenAI.SubagentResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionSubagent = "agent.session.subagent"
    }
}

extension OpenAI.SubagentResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case other(String)
    }
}
