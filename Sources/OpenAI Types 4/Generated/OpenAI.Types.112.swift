public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ApplyPatchToolCall.TypeValue
        public var id: String
        public var callId: String
        public var status: OpenAI.ApplyPatchToolCall.Status
        public var operation: OpenAI.ApplyPatchToolCall.Operation
        public var caller: OpenAI.ToolCallCaller?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            status: OpenAI.ApplyPatchToolCall.Status,
            operation: OpenAI.ApplyPatchToolCall.Operation,
            caller: OpenAI.ToolCallCaller? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.status = status
            self.operation = operation
            self.caller = caller
            self.createdBy = createdBy
            self.type = .applyPatchCall
        }

        private init(
            type: OpenAI.ApplyPatchToolCall.TypeValue,
            id: String,
            callId: String,
            status: OpenAI.ApplyPatchToolCall.Status,
            operation: OpenAI.ApplyPatchToolCall.Operation,
            caller: OpenAI.ToolCallCaller?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.status = status
            self.operation = operation
            self.caller = caller
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.ApplyPatchToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ApplyPatchToolCall.Status {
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

extension OpenAI.ApplyPatchToolCall.Operation {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("create_file") { return .applyPatchCreateFileOperation(try OpenAI.ApplyPatchCreateFileOperation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_file") { return .applyPatchUpdateFileOperation(try OpenAI.ApplyPatchUpdateFileOperation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("delete_file") { return .applyPatchDeleteFileOperation(try OpenAI.ApplyPatchDeleteFileOperation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .applyPatchCreateFileOperation(let value): try OpenAI.ApplyPatchCreateFileOperation.coder.json(value)
                case .applyPatchDeleteFileOperation(let value): try OpenAI.ApplyPatchDeleteFileOperation.coder.json(value)
                case .applyPatchUpdateFileOperation(let value): try OpenAI.ApplyPatchUpdateFileOperation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ApplyPatchToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCall = "apply_patch_call"
    }
}

extension OpenAI.ApplyPatchToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}

extension OpenAI.ApplyPatchToolCall {
    public enum Operation: Hashable, Sendable, JSON.Coded {
        indirect case applyPatchCreateFileOperation(OpenAI.ApplyPatchCreateFileOperation)
        indirect case applyPatchDeleteFileOperation(OpenAI.ApplyPatchDeleteFileOperation)
        indirect case applyPatchUpdateFileOperation(OpenAI.ApplyPatchUpdateFileOperation)
        case other(JSON)
    }
}
