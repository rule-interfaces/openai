public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CustomToolCall.TypeValue
        public var callId: String
        public var name: String
        public var input: String
        public var id: String?
        public var caller: OpenAI.ToolCallCaller?
        public var namespace: String?
        public var async: Bool?

        public init(callId: String, name: String, input: String, id: String? = nil, caller: OpenAI.ToolCallCaller? = nil, namespace: String? = nil, async: Bool? = nil) {
            self.callId = callId
            self.name = name
            self.input = input
            self.id = id
            self.caller = caller
            self.namespace = namespace
            self.async = async
            self.type = .customToolCall
        }

        private init(type: OpenAI.CustomToolCall.TypeValue, callId: String, name: String, input: String, id: String?, caller: OpenAI.ToolCallCaller?, namespace: String?, async: Bool?) {
            self.type = type
            self.callId = callId
            self.name = name
            self.input = input
            self.id = id
            self.caller = caller
            self.namespace = namespace
            self.async = async
        }
    }
}

extension OpenAI.CustomToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CustomToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCall = "custom_tool_call"
    }
}
