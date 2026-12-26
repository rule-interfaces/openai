public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApplyPatchToolCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaApplyPatchToolCallOutputItemParam.TypeValue
        public var callId: String
        public var status: OpenAI.BetaApplyPatchToolCallOutputItemParam.Status
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCallerParam?
        public var output: String?

        public init(
            callId: String,
            status: OpenAI.BetaApplyPatchToolCallOutputItemParam.Status,
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            caller: OpenAI.BetaToolCallCallerParam? = nil,
            output: String? = nil
        ) {
            self.callId = callId
            self.status = status
            self.agent = agent
            self.id = id
            self.caller = caller
            self.output = output
            self.type = .applyPatchCallOutput
        }

        private init(
            type: OpenAI.BetaApplyPatchToolCallOutputItemParam.TypeValue,
            callId: String,
            status: OpenAI.BetaApplyPatchToolCallOutputItemParam.Status,
            agent: OpenAI.BetaAgentTagParam?,
            id: String?,
            caller: OpenAI.BetaToolCallCallerParam?,
            output: String?
        ) {
            self.type = type
            self.callId = callId
            self.status = status
            self.agent = agent
            self.id = id
            self.caller = caller
            self.output = output
        }
    }
}

extension OpenAI.BetaApplyPatchToolCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaApplyPatchToolCallOutputItemParam.Status {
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

extension OpenAI.BetaApplyPatchToolCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCallOutput = "apply_patch_call_output"
    }
}

extension OpenAI.BetaApplyPatchToolCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case other(String)
    }
}
