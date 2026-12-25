public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var output: [OpenAI.FunctionShellCallOutputContentParam]
        public var id: String?
        public var caller: OpenAI.ToolCallCallerParam?
        public var status: OpenAI.FunctionShellCallOutputItemParam.Status?
        public var maxOutputLength: Int64?

        public init(
            callId: String,
            type: String,
            output: [OpenAI.FunctionShellCallOutputContentParam],
            id: String? = nil,
            caller: OpenAI.ToolCallCallerParam? = nil,
            status: OpenAI.FunctionShellCallOutputItemParam.Status? = nil,
            maxOutputLength: Int64? = nil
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

extension OpenAI.FunctionShellCallOutputItemParam {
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
    public struct ApplyPatchToolCallItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callId: String
        public var status: OpenAI.ApplyPatchToolCallItemParam.Status
        public var operation: OpenAI.ApplyPatchOperationParam
        public var id: String?
        public var caller: OpenAI.ToolCallCallerParam?

        public init(
            type: String,
            callId: String,
            status: OpenAI.ApplyPatchToolCallItemParam.Status,
            operation: OpenAI.ApplyPatchOperationParam,
            id: String? = nil,
            caller: OpenAI.ToolCallCallerParam? = nil
        ) {
            self.type = type
            self.callId = callId
            self.status = status
            self.operation = operation
            self.id = id
            self.caller = caller
        }
    }
}

extension OpenAI.ApplyPatchToolCallItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .other(let value): value
            }
        }
    }
}
