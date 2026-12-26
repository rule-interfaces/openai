public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCustomToolCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCustomToolCallOutput.TypeValue
        public var callId: String
        public var output: OpenAI.BetaCustomToolCallOutput.Output
        public var agent: OpenAI.BetaAgentTag?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCallerParam?

        public init(callId: String, output: OpenAI.BetaCustomToolCallOutput.Output, agent: OpenAI.BetaAgentTag? = nil, id: String? = nil, caller: OpenAI.BetaToolCallCallerParam? = nil) {
            self.callId = callId
            self.output = output
            self.agent = agent
            self.id = id
            self.caller = caller
            self.type = .customToolCallOutput
        }

        private init(
            type: OpenAI.BetaCustomToolCallOutput.TypeValue,
            callId: String,
            output: OpenAI.BetaCustomToolCallOutput.Output,
            agent: OpenAI.BetaAgentTag?,
            id: String?,
            caller: OpenAI.BetaToolCallCallerParam?
        ) {
            self.type = type
            self.callId = callId
            self.output = output
            self.agent = agent
            self.id = id
            self.caller = caller
        }
    }
}

extension OpenAI.BetaCustomToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCustomToolCallOutput.Output {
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

extension OpenAI.BetaCustomToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCallOutput = "custom_tool_call_output"
    }
}

extension OpenAI.BetaCustomToolCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.BetaFunctionAndCustomToolCallOutput])
        case other(JSON)
    }
}
