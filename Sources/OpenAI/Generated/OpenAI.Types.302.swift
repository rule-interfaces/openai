public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationResourcePeriodic: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var object: String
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
            type: String,
            id: String,
            object: String,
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

extension OpenAI.AutomationResourcePeriodic {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case active
        case paused
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "active": .active
                case "paused": .paused
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .active: "active"
            case .paused: "paused"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationResourceOnce: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var name: String
        public var target: OpenAI.AutomationTargetResource
        public var metadata: [String: String]
        public var createdBy: OpenAI.AutomationCreatedByResource
        public var runAt: Int64
        public var status: OpenAI.AutomationResourceOnce.Status
        public var pauseReason: String?

        public init(
            type: String,
            id: String,
            object: String,
            createdAt: Int64,
            name: String,
            target: OpenAI.AutomationTargetResource,
            metadata: [String: String],
            createdBy: OpenAI.AutomationCreatedByResource,
            runAt: Int64,
            status: OpenAI.AutomationResourceOnce.Status,
            pauseReason: String? = nil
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

extension OpenAI.AutomationResourceOnce {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case active
        case paused
        case completed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "active": .active
                case "paused": .paused
                case "completed": .completed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .active: "active"
            case .paused: "paused"
            case .completed: "completed"
            case .other(let value): value
            }
        }
    }
}
