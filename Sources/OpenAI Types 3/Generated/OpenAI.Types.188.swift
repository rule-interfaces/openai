public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComputerToolCallOutputResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaComputerToolCallOutputResource.TypeValue
        public var id: String
        public var callId: String
        public var output: OpenAI.BetaComputerScreenshotImage
        public var status: OpenAI.BetaComputerToolCallOutputResource.Status
        public var agent: OpenAI.BetaAgentTag?
        public var acknowledgedSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam]?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            output: OpenAI.BetaComputerScreenshotImage,
            status: OpenAI.BetaComputerToolCallOutputResource.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            acknowledgedSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam]? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.output = output
            self.status = status
            self.agent = agent
            self.acknowledgedSafetyChecks = acknowledgedSafetyChecks
            self.createdBy = createdBy
            self.type = .computerCallOutput
        }

        private init(
            type: OpenAI.BetaComputerToolCallOutputResource.TypeValue,
            id: String,
            callId: String,
            output: OpenAI.BetaComputerScreenshotImage,
            status: OpenAI.BetaComputerToolCallOutputResource.Status,
            agent: OpenAI.BetaAgentTag?,
            acknowledgedSafetyChecks: [OpenAI.BetaComputerCallSafetyCheckParam]?,
            createdBy: String?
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

extension OpenAI.BetaComputerToolCallOutputResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaComputerToolCallOutputResource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "incomplete": .incomplete
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaComputerToolCallOutputResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerCallOutput = "computer_call_output"
    }
}

extension OpenAI.BetaComputerToolCallOutputResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case incomplete
        case failed
        case other(String)
    }
}
