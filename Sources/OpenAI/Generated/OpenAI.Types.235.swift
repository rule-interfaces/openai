public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerToolCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var pendingSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam]
        public var status: OpenAI.ComputerToolCall.Status
        public var action: OpenAI.ComputerAction?
        public var actions: [OpenAI.ComputerAction]?

        public init(
            type: String,
            id: String,
            callId: String,
            pendingSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam],
            status: OpenAI.ComputerToolCall.Status,
            action: OpenAI.ComputerAction? = nil,
            actions: [OpenAI.ComputerAction]? = nil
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

extension OpenAI.ComputerToolCall {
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
    public struct ComputerCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var output: OpenAI.ComputerScreenshotImage
        public var id: String?
        public var acknowledgedSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam]?
        public var status: OpenAI.ComputerCallOutputItemParam.Status?

        public init(
            callId: String,
            type: String,
            output: OpenAI.ComputerScreenshotImage,
            id: String? = nil,
            acknowledgedSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam]? = nil,
            status: OpenAI.ComputerCallOutputItemParam.Status? = nil
        ) {
            self.callId = callId
            self.type = type
            self.output = output
            self.id = id
            self.acknowledgedSafetyChecks = acknowledgedSafetyChecks
            self.status = status
        }
    }
}

extension OpenAI.ComputerCallOutputItemParam {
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
