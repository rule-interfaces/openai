public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPatchToolCallOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var status: OpenAI.ApplyPatchToolCallOutput.Status
        public var caller: OpenAI.ToolCallCaller?
        public var output: String?
        public var createdBy: String?

        public init(type: String, id: String, callId: String, status: OpenAI.ApplyPatchToolCallOutput.Status, caller: OpenAI.ToolCallCaller? = nil, output: String? = nil, createdBy: String? = nil) {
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

extension OpenAI.ApplyPatchToolCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case completed
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "completed": .completed
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .completed: "completed"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPApprovalResponseResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var approvalRequestId: String
        public var approve: Bool
        public var reason: String?

        public init(type: String, id: String, approvalRequestId: String, approve: Bool, reason: String? = nil) {
            self.type = type
            self.id = id
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.reason = reason
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolCallOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callId: String
        public var output: OpenAI.CustomToolCallOutput.Output
        public var id: String?
        public var caller: OpenAI.ToolCallCallerParam?

        public init(type: String, callId: String, output: OpenAI.CustomToolCallOutput.Output, id: String? = nil, caller: OpenAI.ToolCallCallerParam? = nil) {
            self.type = type
            self.callId = callId
            self.output = output
            self.id = id
            self.caller = caller
        }
    }
}

extension OpenAI.CustomToolCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.FunctionAndCustomToolCallOutput])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.FunctionAndCustomToolCallOutput.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.FunctionAndCustomToolCallOutput.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
