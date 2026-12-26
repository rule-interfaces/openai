public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationResourcePeriodic: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AutomationResourcePeriodic.TypeValue
        public var id: String
        public let object: OpenAI.AutomationResourcePeriodic.Object
        public var createdAt: Int64
        public var name: String
        public var target: OpenAI.AutomationTargetResource
        public var metadata: [String: String]
        public var createdBy: OpenAI.AutomationCreatedByResource
        public var expression: String
        public var timezone: String
        public var status: OpenAI.AutomationResourcePeriodic.Status
        public var pauseReason: String?

        public init(
            id: String,
            createdAt: Int64,
            name: String,
            target: OpenAI.AutomationTargetResource,
            metadata: [String: String],
            createdBy: OpenAI.AutomationCreatedByResource,
            expression: String,
            timezone: String,
            status: OpenAI.AutomationResourcePeriodic.Status,
            pauseReason: String? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.name = name
            self.target = target
            self.metadata = metadata
            self.createdBy = createdBy
            self.expression = expression
            self.timezone = timezone
            self.status = status
            self.pauseReason = pauseReason
            self.type = .periodic
            self.object = .agentAutomation
        }

        private init(
            type: OpenAI.AutomationResourcePeriodic.TypeValue,
            id: String,
            object: OpenAI.AutomationResourcePeriodic.Object,
            createdAt: Int64,
            name: String,
            target: OpenAI.AutomationTargetResource,
            metadata: [String: String],
            createdBy: OpenAI.AutomationCreatedByResource,
            expression: String,
            timezone: String,
            status: OpenAI.AutomationResourcePeriodic.Status,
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
            self.expression = expression
            self.timezone = timezone
            self.status = status
            self.pauseReason = pauseReason
        }
    }
}

extension OpenAI.AutomationResourcePeriodic.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AutomationResourcePeriodic.Object {
    public var description: String { rawValue }
}

extension OpenAI.AutomationResourcePeriodic.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension OpenAI.AutomationResourcePeriodic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case periodic
    }
}

extension OpenAI.AutomationResourcePeriodic {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentAutomation = "agent.automation"
    }
}

extension OpenAI.AutomationResourcePeriodic {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}
