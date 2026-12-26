public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.ComputerCallOutputItemParam.TypeValue
        public var output: OpenAI.ComputerScreenshotImage
        public var id: String?
        public var acknowledgedSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam]?
        public var status: OpenAI.ComputerCallOutputItemParam.Status?

        public init(
            callId: String,
            output: OpenAI.ComputerScreenshotImage,
            id: String? = nil,
            acknowledgedSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam]? = nil,
            status: OpenAI.ComputerCallOutputItemParam.Status? = nil
        ) {
            self.callId = callId
            self.output = output
            self.id = id
            self.acknowledgedSafetyChecks = acknowledgedSafetyChecks
            self.status = status
            self.type = .computerCallOutput
        }

        private init(
            callId: String,
            type: OpenAI.ComputerCallOutputItemParam.TypeValue,
            output: OpenAI.ComputerScreenshotImage,
            id: String?,
            acknowledgedSafetyChecks: [OpenAI.ComputerCallSafetyCheckParam]?,
            status: OpenAI.ComputerCallOutputItemParam.Status?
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

extension OpenAI.ComputerCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ComputerCallOutputItemParam.Status {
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

extension OpenAI.ComputerCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerCallOutput = "computer_call_output"
    }
}

extension OpenAI.ComputerCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
