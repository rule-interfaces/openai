public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCallOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var status: OpenAI.BetaFunctionShellCallOutput.Status
        public var output: [OpenAI.BetaFunctionShellCallOutputContent]
        public var agent: OpenAI.BetaAgentTag?
        public var caller: OpenAI.BetaToolCallCaller?
        public var maxOutputLength: Int64?
        public var createdBy: String?

        public init(
            type: String,
            id: String,
            callId: String,
            status: OpenAI.BetaFunctionShellCallOutput.Status,
            output: [OpenAI.BetaFunctionShellCallOutputContent],
            agent: OpenAI.BetaAgentTag? = nil,
            caller: OpenAI.BetaToolCallCaller? = nil,
            maxOutputLength: Int64? = nil,
            createdBy: String? = nil
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.status = status
            self.output = output
            self.agent = agent
            self.caller = caller
            self.maxOutputLength = maxOutputLength
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.BetaFunctionShellCallOutput {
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
