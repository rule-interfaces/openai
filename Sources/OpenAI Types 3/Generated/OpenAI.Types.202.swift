public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComputerCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.BetaComputerCallOutputItemParam.TypeValue
        public var output: OpenAI.BetaComputerScreenshotImage
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var acknowledgedSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam]?
        public var status: OpenAI.BetaComputerCallOutputItemParam.Status?

        public init(
            callId: String,
            output: OpenAI.BetaComputerScreenshotImage,
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            acknowledgedSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam]? = nil,
            status: OpenAI.BetaComputerCallOutputItemParam.Status? = nil
        ) {
            self.callId = callId
            self.output = output
            self.agent = agent
            self.id = id
            self.acknowledgedSafetyChecks = acknowledgedSafetyChecks
            self.status = status
            self.type = .computerCallOutput
        }

        private init(
            callId: String,
            type: OpenAI.BetaComputerCallOutputItemParam.TypeValue,
            output: OpenAI.BetaComputerScreenshotImage,
            agent: OpenAI.BetaAgentTagParam?,
            id: String?,
            acknowledgedSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam]?,
            status: OpenAI.BetaComputerCallOutputItemParam.Status?
        ) {
            self.callId = callId
            self.type = type
            self.output = output
            self.agent = agent
            self.id = id
            self.acknowledgedSafetyChecks = acknowledgedSafetyChecks
            self.status = status
        }
    }
}

extension OpenAI.BetaComputerCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaComputerCallOutputItemParam.Status {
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

extension OpenAI.BetaComputerCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerCallOutput = "computer_call_output"
    }
}

extension OpenAI.BetaComputerCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
