public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchToolCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ApplyPatchToolCallOutputItemParam.TypeValue
        public var callId: String
        public var status: OpenAI.ApplyPatchToolCallOutputItemParam.Status
        public var id: String?
        public var caller: OpenAI.ToolCallCallerParam?
        public var output: String?

        public init(callId: String, status: OpenAI.ApplyPatchToolCallOutputItemParam.Status, id: String? = nil, caller: OpenAI.ToolCallCallerParam? = nil, output: String? = nil) {
            self.callId = callId
            self.status = status
            self.id = id
            self.caller = caller
            self.output = output
            self.type = .applyPatchCallOutput
        }

        private init(
            type: OpenAI.ApplyPatchToolCallOutputItemParam.TypeValue,
            callId: String,
            status: OpenAI.ApplyPatchToolCallOutputItemParam.Status,
            id: String?,
            caller: OpenAI.ToolCallCallerParam?,
            output: String?
        ) {
            self.type = type
            self.callId = callId
            self.status = status
            self.id = id
            self.caller = caller
            self.output = output
        }
    }
}

extension OpenAI.ApplyPatchToolCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ApplyPatchToolCallOutputItemParam.Status {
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

extension OpenAI.ApplyPatchToolCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCallOutput = "apply_patch_call_output"
    }
}

extension OpenAI.ApplyPatchToolCallOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case other(String)
    }
}
