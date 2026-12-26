public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApplyPatchToolCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaApplyPatchToolCallOutput.TypeValue
        public var id: String
        public var callId: String
        public var status: OpenAI.BetaApplyPatchToolCallOutput.Status
        public var agent: OpenAI.BetaAgentTag?
        public var caller: OpenAI.BetaToolCallCaller?
        public var output: String?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            status: OpenAI.BetaApplyPatchToolCallOutput.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            caller: OpenAI.BetaToolCallCaller? = nil,
            output: String? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.status = status
            self.agent = agent
            self.caller = caller
            self.output = output
            self.createdBy = createdBy
            self.type = .applyPatchCallOutput
        }

        private init(
            type: OpenAI.BetaApplyPatchToolCallOutput.TypeValue,
            id: String,
            callId: String,
            status: OpenAI.BetaApplyPatchToolCallOutput.Status,
            agent: OpenAI.BetaAgentTag?,
            caller: OpenAI.BetaToolCallCaller?,
            output: String?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.status = status
            self.agent = agent
            self.caller = caller
            self.output = output
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.BetaApplyPatchToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaApplyPatchToolCallOutput.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaApplyPatchToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCallOutput = "apply_patch_call_output"
    }
}

extension OpenAI.BetaApplyPatchToolCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case other(String)
    }
}
