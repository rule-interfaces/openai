public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApplyPatchToolCallItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaApplyPatchToolCallItemParam.TypeValue
        public var callId: String
        public var status: OpenAI.BetaApplyPatchToolCallItemParam.Status
        public var operation: OpenAI.BetaApplyPatchOperationParam
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCallerParam?

        public init(
            callId: String,
            status: OpenAI.BetaApplyPatchToolCallItemParam.Status,
            operation: OpenAI.BetaApplyPatchOperationParam,
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil,
            caller: OpenAI.BetaToolCallCallerParam? = nil
        ) {
            self.callId = callId
            self.status = status
            self.operation = operation
            self.agent = agent
            self.id = id
            self.caller = caller
            self.type = .applyPatchCall
        }

        private init(
            type: OpenAI.BetaApplyPatchToolCallItemParam.TypeValue,
            callId: String,
            status: OpenAI.BetaApplyPatchToolCallItemParam.Status,
            operation: OpenAI.BetaApplyPatchOperationParam,
            agent: OpenAI.BetaAgentTagParam?,
            id: String?,
            caller: OpenAI.BetaToolCallCallerParam?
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

extension OpenAI.BetaApplyPatchToolCallItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaApplyPatchToolCallItemParam.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaApplyPatchToolCallItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCall = "apply_patch_call"
    }
}

extension OpenAI.BetaApplyPatchToolCallItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}
