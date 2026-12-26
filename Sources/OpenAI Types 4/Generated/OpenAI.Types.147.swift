public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCustomToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCustomToolCall.TypeValue
        public var callId: String
        public var name: String
        public var input: String
        public var agent: OpenAI.BetaAgentTag?
        public var id: String?
        public var caller: OpenAI.BetaToolCallCaller?
        public var namespace: String?
        public var async: Bool?

        public init(
            callId: String,
            name: String,
            input: String,
            agent: OpenAI.BetaAgentTag? = nil,
            id: String? = nil,
            caller: OpenAI.BetaToolCallCaller? = nil,
            namespace: String? = nil,
            async: Bool? = nil
        ) {
            self.callId = callId
            self.name = name
            self.input = input
            self.agent = agent
            self.id = id
            self.caller = caller
            self.namespace = namespace
            self.async = async
            self.type = .customToolCall
        }

        private init(
            type: OpenAI.BetaCustomToolCall.TypeValue,
            callId: String,
            name: String,
            input: String,
            agent: OpenAI.BetaAgentTag?,
            id: String?,
            caller: OpenAI.BetaToolCallCaller?,
            namespace: String?,
            async: Bool?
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

extension OpenAI.BetaCustomToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCustomToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCall = "custom_tool_call"
    }
}
