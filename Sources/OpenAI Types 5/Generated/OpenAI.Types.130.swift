public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.BetaFunctionShellCallOutputItemParam.TypeValue
        public var output: [OpenAI.BetaFunctionShellCallOutputContentParam]
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCallerParam?
        public var status: OpenAI.BetaFunctionShellCallOutputItemParam.Status?
        public var maxOutputLength: Int64?

        public init(
            callId: String,
            output: [OpenAI.BetaFunctionShellCallOutputContentParam],
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            caller: OpenAI.BetaToolCallCallerParam? = nil,
            status: OpenAI.BetaFunctionShellCallOutputItemParam.Status? = nil,
            maxOutputLength: Int64? = nil
        ) {
            self.callId = callId
            self.output = output
            self.agent = agent
            self.id = id
            self.caller = caller
            self.status = status
            self.maxOutputLength = maxOutputLength
            self.type = .shellCallOutput
        }

        private init(
            callId: String,
            type: OpenAI.BetaFunctionShellCallOutputItemParam.TypeValue,
            output: [OpenAI.BetaFunctionShellCallOutputContentParam],
            agent: OpenAI.BetaAgentTagParam?,
            id: String?,
            caller: OpenAI.BetaToolCallCallerParam?,
            status: OpenAI.BetaFunctionShellCallOutputItemParam.Status?,
            maxOutputLength: Int64?
        ) {
            self.callId = callId
            self.type = type
            self.output = output
            self.agent = agent
            self.id = id
            self.caller = caller
            self.status = status
            self.maxOutputLength = maxOutputLength
        }
    }
}

extension OpenAI.BetaFunctionShellCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFunctionShellCallOutputItemParam.Status {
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

extension OpenAI.BetaFunctionShellCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shellCallOutput = "shell_call_output"
    }
}

extension OpenAI.BetaFunctionShellCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
