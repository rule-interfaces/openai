public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationResourceOnce: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AutomationResourceOnce.TypeValue
        public var id: String
        public let object: OpenAI.AutomationResourceOnce.Object
        public var createdAt: Int64
        public var name: String
        public var target: OpenAI.AutomationTargetResource
        public var metadata: [String: String]
        public var createdBy: OpenAI.AutomationCreatedByResource
        public var runAt: Int64
        public var status: OpenAI.AutomationResourceOnce.Status
        public var pauseReason: String?

        public init(
            id: String,
            createdAt: Int64,
            name: String,
            target: OpenAI.AutomationTargetResource,
            metadata: [String: String],
            createdBy: OpenAI.AutomationCreatedByResource,
            runAt: Int64,
            status: OpenAI.AutomationResourceOnce.Status,
            pauseReason: String? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.name = name
            self.target = target
            self.metadata = metadata
            self.createdBy = createdBy
            self.runAt = runAt
            self.status = status
            self.pauseReason = pauseReason
            self.type = .once
            self.object = .agentAutomation
        }

        private init(
            type: OpenAI.AutomationResourceOnce.TypeValue,
            id: String,
            object: OpenAI.AutomationResourceOnce.Object,
            createdAt: Int64,
            name: String,
            target: OpenAI.AutomationTargetResource,
            metadata: [String: String],
            createdBy: OpenAI.AutomationCreatedByResource,
            runAt: Int64,
            status: OpenAI.AutomationResourceOnce.Status,
            pauseReason: String?
        ) {
            self.type = type
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.name = name
            self.target = target
            self.metadata = metadata
            self.createdBy = createdBy
            self.runAt = runAt
            self.status = status
            self.pauseReason = pauseReason
        }
    }
}

extension OpenAI.AutomationResourceOnce.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AutomationResourceOnce.Object {
    public var description: String { rawValue }
}

extension OpenAI.AutomationResourceOnce.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "paused": .paused
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .paused: "paused"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension OpenAI.AutomationResourceOnce {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case once
    }
}

extension OpenAI.AutomationResourceOnce {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentAutomation = "agent.automation"
    }
}

extension OpenAI.AutomationResourceOnce {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case completed
        case other(String)
    }
}
