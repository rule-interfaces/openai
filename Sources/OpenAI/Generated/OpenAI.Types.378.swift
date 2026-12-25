public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComputerCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var output: OpenAI.BetaComputerScreenshotImage
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var acknowledgedSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam]?
        public var status: OpenAI.BetaComputerCallOutputItemParam.Status?

        public init(
            callId: String,
            type: String,
            output: OpenAI.BetaComputerScreenshotImage,
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            acknowledgedSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam]? = nil,
            status: OpenAI.BetaComputerCallOutputItemParam.Status? = nil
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

extension OpenAI.BetaComputerCallOutputItemParam {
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
