public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFunctionShellCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var output: [OpenAI.BetaFunctionShellCallOutputContentParam]
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCallerParam?
        public var status: OpenAI.BetaFunctionShellCallOutputItemParam.Status?
        public var maxOutputLength: Int64?

        public init(
            callId: String,
            type: String,
            output: [OpenAI.BetaFunctionShellCallOutputContentParam],
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            caller: OpenAI.BetaToolCallCallerParam? = nil,
            status: OpenAI.BetaFunctionShellCallOutputItemParam.Status? = nil,
            maxOutputLength: Int64? = nil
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

extension OpenAI.BetaFunctionShellCallOutputItemParam {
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
    public struct BetaApplyPatchToolCallItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callId: String
        public var status: OpenAI.BetaApplyPatchToolCallItemParam.Status
        public var operation: OpenAI.BetaApplyPatchOperationParam
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCallerParam?

        public init(
            type: String,
            callId: String,
            status: OpenAI.BetaApplyPatchToolCallItemParam.Status,
            operation: OpenAI.BetaApplyPatchOperationParam,
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            caller: OpenAI.BetaToolCallCallerParam? = nil
        ) {
            self.type = type
            self.callId = callId
            self.status = status
            self.operation = operation
            self.agent = agent
            self.id = id
            self.caller = caller
        }
    }
}

extension OpenAI.BetaApplyPatchToolCallItemParam {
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
