public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchToolCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ApplyPatchToolCallOutput.TypeValue
        public var id: String
        public var callId: String
        public var status: OpenAI.ApplyPatchToolCallOutput.Status
        public var caller: OpenAI.ToolCallCaller?
        public var output: String?
        public var createdBy: String?

        public init(id: String, callId: String, status: OpenAI.ApplyPatchToolCallOutput.Status, caller: OpenAI.ToolCallCaller? = nil, output: String? = nil, createdBy: String? = nil) {
            self.id = id
            self.callId = callId
            self.status = status
            self.caller = caller
            self.output = output
            self.createdBy = createdBy
            self.type = .applyPatchCallOutput
        }

        private init(
            type: OpenAI.ApplyPatchToolCallOutput.TypeValue,
            id: String,
            callId: String,
            status: OpenAI.ApplyPatchToolCallOutput.Status,
            caller: OpenAI.ToolCallCaller?,
            output: String?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.status = status
            self.caller = caller
            self.output = output
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.ApplyPatchToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ApplyPatchToolCallOutput.Status {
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

extension OpenAI.ApplyPatchToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCallOutput = "apply_patch_call_output"
    }
}

extension OpenAI.ApplyPatchToolCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case failed
        case other(String)
    }
}
