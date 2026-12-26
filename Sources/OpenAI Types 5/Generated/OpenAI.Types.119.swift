public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComputerToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaComputerToolCall.TypeValue
        public var id: String
        public var callId: String
        public var pendingSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam]
        public var status: OpenAI.BetaComputerToolCall.Status
        public var agent: OpenAI.BetaAgentTag?
        public var action: OpenAI.BetaComputerAction?
        public var actions: [OpenAI.BetaComputerAction]?

        public init(
            id: String,
            callId: String,
            pendingSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam],
            status: OpenAI.BetaComputerToolCall.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            action: OpenAI.BetaComputerAction? = nil,
            actions: [OpenAI.BetaComputerAction]? = nil
        ) {
            self.id = id
            self.callId = callId
            self.pendingSafetyChecks = pendingSafetyChecks
            self.status = status
            self.agent = agent
            self.action = action
            self.actions = actions
            self.type = .computerCall
        }

        private init(
            type: OpenAI.BetaComputerToolCall.TypeValue,
            id: String,
            callId: String,
            pendingSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam],
            status: OpenAI.BetaComputerToolCall.Status,
            agent: OpenAI.BetaAgentTag?,
            action: OpenAI.BetaComputerAction?,
            actions: [OpenAI.BetaComputerAction]?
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

extension OpenAI.BetaComputerToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaComputerToolCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaComputerToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerCall = "computer_call"
    }
}

extension OpenAI.BetaComputerToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
