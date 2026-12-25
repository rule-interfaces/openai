public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComputerToolCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var pendingSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam]
        public var status: OpenAI.BetaComputerToolCall.Status
        public var agent: OpenAI.BetaAgentTag?
        public var action: OpenAI.BetaComputerAction?
        public var actions: [OpenAI.BetaComputerAction]?

        public init(
            type: String,
            id: String,
            callId: String,
            pendingSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam],
            status: OpenAI.BetaComputerToolCall.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            action: OpenAI.BetaComputerAction? = nil,
            actions: [OpenAI.BetaComputerAction]? = nil
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.pendingSafetyChecks = pendingSafetyChecks
            self.status = status
            self.agent = agent
            self.action = action
            self.actions = actions
        }
    }
}

extension OpenAI.BetaComputerToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case incomplete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "incomplete": .incomplete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComputerToolCallOutputResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var output: OpenAI.BetaComputerScreenshotImage
        public var status: OpenAI.BetaComputerToolCallOutputResource.Status
        public var agent: OpenAI.BetaAgentTag?
        public var acknowledgedSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam]?
        public var createdBy: String?

        public init(
            type: String,
            id: String,
            callId: String,
            output: OpenAI.BetaComputerScreenshotImage,
            status: OpenAI.BetaComputerToolCallOutputResource.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            acknowledgedSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam]? = nil,
            createdBy: String? = nil
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.output = output
            self.status = status
            self.agent = agent
            self.acknowledgedSafetyChecks = acknowledgedSafetyChecks
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.BetaComputerToolCallOutputResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case completed
        case incomplete
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "completed": .completed
                case "incomplete": .incomplete
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}
