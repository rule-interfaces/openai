public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCustomToolCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callId: String
        public var name: String
        public var input: String
        public var agent: OpenAI.BetaAgentTag?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCaller?
        public var namespace: String?
        public var async: Bool?

        public init(
            type: String,
            callId: String,
            name: String,
            input: String,
            agent: OpenAI.BetaAgentTag? = nil,
            id: String? = nil,
            caller: OpenAI.BetaToolCallCaller? = nil,
            namespace: String? = nil,
            async: Bool? = nil
        ) {
            self.type = type
            self.callId = callId
            self.name = name
            self.input = input
            self.agent = agent
            self.id = id
            self.caller = caller
            self.namespace = namespace
            self.async = async
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCustomToolCallOutput: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callId: String
        public var output: OpenAI.BetaCustomToolCallOutput.Output
        public var agent: OpenAI.BetaAgentTag?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCallerParam?

        public init(type: String, callId: String, output: OpenAI.BetaCustomToolCallOutput.Output, agent: OpenAI.BetaAgentTag? = nil, id: String? = nil, caller: OpenAI.BetaToolCallCallerParam? = nil) {
            self.type = type
            self.callId = callId
            self.output = output
            self.agent = agent
            self.id = id
            self.caller = caller
        }
    }
}

extension OpenAI.BetaCustomToolCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.BetaFunctionAndCustomToolCallOutput])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.BetaFunctionAndCustomToolCallOutput.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.BetaFunctionAndCustomToolCallOutput.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
