public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var callId: String
        public var name: String
        public var input: String
        public var id: String?
        public var caller: OpenAI.ToolCallCaller?
        public var namespace: String?
        public var async: Bool?

        public init(type: String, callId: String, name: String, input: String, id: String? = nil, caller: OpenAI.ToolCallCaller? = nil, namespace: String? = nil, async: Bool? = nil) {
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
