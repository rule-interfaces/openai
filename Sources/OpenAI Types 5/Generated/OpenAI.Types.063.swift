public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ComputerToolCall.TypeValue
        public var id: String
        public var callId: String
        public var pendingSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam]
        public var status: OpenAI.ComputerToolCall.Status
        public var action: OpenAI.ComputerAction?
        public var actions: [OpenAI.ComputerAction]?

        public init(
            id: String,
            callId: String,
            pendingSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam],
            status: OpenAI.ComputerToolCall.Status,
            action: OpenAI.ComputerAction? = nil,
            actions: [OpenAI.ComputerAction]? = nil
        ) {
            self.id = id
            self.callId = callId
            self.pendingSafetyChecks = pendingSafetyChecks
            self.status = status
            self.action = action
            self.actions = actions
            self.type = .computerCall
        }

        private init(
            type: OpenAI.ComputerToolCall.TypeValue,
            id: String,
            callId: String,
            pendingSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam],
            status: OpenAI.ComputerToolCall.Status,
            action: OpenAI.ComputerAction?,
            actions: [OpenAI.ComputerAction]?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.pendingSafetyChecks = pendingSafetyChecks
            self.status = status
            self.action = action
            self.actions = actions
        }
    }
}

extension OpenAI.ComputerToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ComputerToolCall.Status {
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

extension OpenAI.ComputerToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerCall = "computer_call"
    }
}

extension OpenAI.ComputerToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
