public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaFunctionShellCallOutput.TypeValue
        public var id: String
        public var callId: String
        public var status: OpenAI.BetaFunctionShellCallOutput.Status
        public var output: [OpenAI.BetaFunctionShellCallOutputContent]
        public var agent: OpenAI.BetaAgentTag?
        public var caller: OpenAI.BetaToolCallCaller?
        public var maxOutputLength: Int64?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            status: OpenAI.BetaFunctionShellCallOutput.Status,
            output: [OpenAI.BetaFunctionShellCallOutputContent],
            agent: OpenAI.BetaAgentTag? = nil,
            caller: OpenAI.BetaToolCallCaller? = nil,
            maxOutputLength: Int64? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.status = status
            self.output = output
            self.agent = agent
            self.caller = caller
            self.maxOutputLength = maxOutputLength
            self.createdBy = createdBy
            self.type = .shellCallOutput
        }

        private init(
            type: OpenAI.BetaFunctionShellCallOutput.TypeValue,
            id: String,
            callId: String,
            status: OpenAI.BetaFunctionShellCallOutput.Status,
            output: [OpenAI.BetaFunctionShellCallOutputContent],
            agent: OpenAI.BetaAgentTag?,
            caller: OpenAI.BetaToolCallCaller?,
            maxOutputLength: Int64?,
            createdBy: String?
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

extension OpenAI.BetaFunctionShellCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFunctionShellCallOutput.Status {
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

extension OpenAI.BetaFunctionShellCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shellCallOutput = "shell_call_output"
    }
}

extension OpenAI.BetaFunctionShellCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
