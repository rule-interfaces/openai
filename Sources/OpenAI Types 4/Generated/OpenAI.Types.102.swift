public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchToolCallItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ApplyPatchToolCallItemParam.TypeValue
        public var callId: String
        public var status: OpenAI.ApplyPatchToolCallItemParam.Status
        public var operation: OpenAI.ApplyPatchOperationParam
        public var id: String?
        public var caller: OpenAI.ToolCallCallerParam?

        public init(callId: String, status: OpenAI.ApplyPatchToolCallItemParam.Status, operation: OpenAI.ApplyPatchOperationParam, id: String? = nil, caller: OpenAI.ToolCallCallerParam? = nil) {
            self.callId = callId
            self.status = status
            self.operation = operation
            self.id = id
            self.caller = caller
            self.type = .applyPatchCall
        }

        private init(
            type: OpenAI.ApplyPatchToolCallItemParam.TypeValue,
            callId: String,
            status: OpenAI.ApplyPatchToolCallItemParam.Status,
            operation: OpenAI.ApplyPatchOperationParam,
            id: String?,
            caller: OpenAI.ToolCallCallerParam?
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

extension OpenAI.ApplyPatchToolCallItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ApplyPatchToolCallItemParam.Status {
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

extension OpenAI.ApplyPatchToolCallItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCall = "apply_patch_call"
    }
}

extension OpenAI.ApplyPatchToolCallItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}
