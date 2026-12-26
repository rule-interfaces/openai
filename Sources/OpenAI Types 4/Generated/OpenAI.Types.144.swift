public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaApplyPatchToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaApplyPatchToolCall.TypeValue
        public var id: String
        public var callId: String
        public var status: OpenAI.BetaApplyPatchToolCall.Status
        public var operation: OpenAI.BetaApplyPatchToolCall.Operation
        public var agent: OpenAI.BetaAgentTag?
        public var caller: OpenAI.BetaToolCallCaller?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            status: OpenAI.BetaApplyPatchToolCall.Status,
            operation: OpenAI.BetaApplyPatchToolCall.Operation,
            agent: OpenAI.BetaAgentTag? = nil,
            caller: OpenAI.BetaToolCallCaller? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.status = status
            self.operation = operation
            self.agent = agent
            self.caller = caller
            self.createdBy = createdBy
            self.type = .applyPatchCall
        }

        private init(
            type: OpenAI.BetaApplyPatchToolCall.TypeValue,
            id: String,
            callId: String,
            status: OpenAI.BetaApplyPatchToolCall.Status,
            operation: OpenAI.BetaApplyPatchToolCall.Operation,
            agent: OpenAI.BetaAgentTag?,
            caller: OpenAI.BetaToolCallCaller?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.status = status
            self.operation = operation
            self.agent = agent
            self.caller = caller
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.BetaApplyPatchToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaApplyPatchToolCall.Status {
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

extension OpenAI.BetaApplyPatchToolCall.Operation {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("create_file") { return .betaApplyPatchCreateFileOperation(try OpenAI.BetaApplyPatchCreateFileOperation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_file") { return .betaApplyPatchUpdateFileOperation(try OpenAI.BetaApplyPatchUpdateFileOperation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("delete_file") { return .betaApplyPatchDeleteFileOperation(try OpenAI.BetaApplyPatchDeleteFileOperation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaApplyPatchCreateFileOperation(let value): try OpenAI.BetaApplyPatchCreateFileOperation.coder.json(value)
                case .betaApplyPatchDeleteFileOperation(let value): try OpenAI.BetaApplyPatchDeleteFileOperation.coder.json(value)
                case .betaApplyPatchUpdateFileOperation(let value): try OpenAI.BetaApplyPatchUpdateFileOperation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaApplyPatchToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyPatchCall = "apply_patch_call"
    }
}

extension OpenAI.BetaApplyPatchToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}

extension OpenAI.BetaApplyPatchToolCall {
    public enum Operation: Hashable, Sendable, JSON.Coded {
        indirect case betaApplyPatchCreateFileOperation(OpenAI.BetaApplyPatchCreateFileOperation)
        indirect case betaApplyPatchDeleteFileOperation(OpenAI.BetaApplyPatchDeleteFileOperation)
        indirect case betaApplyPatchUpdateFileOperation(OpenAI.BetaApplyPatchUpdateFileOperation)
        case other(JSON)
    }
}
