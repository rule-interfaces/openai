public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionFunctionParamFunctionCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callId: String
        public var name: String
        public var arguments: String

        public init(type: String, callId: String, name: String, arguments: String) {
            self.type = type
            self.callId = callId
            self.name = name
            self.arguments = arguments
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionFunctionParamFunctionCallOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callId: String
        public var output: String

        public init(type: String, callId: String, output: String) {
            self.type = type
            self.callId = callId
            self.output = output
        }
    }
}

extension OpenAI {
    public enum OutcomeInputResource: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.InputContentResource])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.InputContentResource.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.InputContentResource.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionRequiredActionResourceMcpApprovalRequest: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var turnId: String
        public var requestId: String
        public var request: OpenAI.McpApprovalRequestResourceMcpToolCall

        public init(type: String, turnId: String, requestId: String, request: OpenAI.McpApprovalRequestResourceMcpToolCall) {
            self.type = type
            self.turnId = turnId
            self.requestId = requestId
            self.request = request
        }
    }
}
