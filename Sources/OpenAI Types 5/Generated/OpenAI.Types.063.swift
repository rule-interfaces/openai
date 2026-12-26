public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.FunctionShellCallOutputItemParam.TypeValue
        public var output: [OpenAI.FunctionShellCallOutputContentParam]
        public var id: String?
        public var caller: OpenAI.ToolCallCallerParam?
        public var status: OpenAI.FunctionShellCallOutputItemParam.Status?
        public var maxOutputLength: Int64?

        public init(
            callId: String,
            output: [OpenAI.FunctionShellCallOutputContentParam],
            id: String? = nil,
            caller: OpenAI.ToolCallCallerParam? = nil,
            status: OpenAI.FunctionShellCallOutputItemParam.Status? = nil,
            maxOutputLength: Int64? = nil
        ) {
            self.callId = callId
            self.output = output
            self.id = id
            self.caller = caller
            self.status = status
            self.maxOutputLength = maxOutputLength
            self.type = .shellCallOutput
        }

        private init(
            callId: String,
            type: OpenAI.FunctionShellCallOutputItemParam.TypeValue,
            output: [OpenAI.FunctionShellCallOutputContentParam],
            id: String?,
            caller: OpenAI.ToolCallCallerParam?,
            status: OpenAI.FunctionShellCallOutputItemParam.Status?,
            maxOutputLength: Int64?
        ) {
            self.callId = callId
            self.type = type
            self.output = output
            self.id = id
            self.caller = caller
            self.status = status
            self.maxOutputLength = maxOutputLength
        }
    }
}

extension OpenAI.FunctionShellCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FunctionShellCallOutputItemParam.Status {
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

extension OpenAI.FunctionShellCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shellCallOutput = "shell_call_output"
    }
}

extension OpenAI.FunctionShellCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
