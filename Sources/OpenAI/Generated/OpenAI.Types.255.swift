public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var status: OpenAI.FunctionShellCallOutput.Status
        public var output: [OpenAI.FunctionShellCallOutputContent]
        public var caller: OpenAI.ToolCallCaller?
        public var maxOutputLength: Int64?
        public var createdBy: String?

        public init(
            type: String,
            id: String,
            callId: String,
            status: OpenAI.FunctionShellCallOutput.Status,
            output: [OpenAI.FunctionShellCallOutputContent],
            caller: OpenAI.ToolCallCaller? = nil,
            maxOutputLength: Int64? = nil,
            createdBy: String? = nil
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.status = status
            self.output = output
            self.caller = caller
            self.maxOutputLength = maxOutputLength
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.FunctionShellCallOutput {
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
