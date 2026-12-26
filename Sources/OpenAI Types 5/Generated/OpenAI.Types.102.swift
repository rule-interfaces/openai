public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputParamAgentSessionInputToolResult: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionInputParamAgentSessionInputToolResult.TypeValue
        public var turnId: String
        public var callId: String
        public var success: Bool
        public var output: OpenAI.FunctionCallOutputParam?
        public var error: String?

        public init(turnId: String, callId: String, success: Bool, output: OpenAI.FunctionCallOutputParam? = nil, error: String? = nil) {
            self.turnId = turnId
            self.callId = callId
            self.success = success
            self.output = output
            self.error = error
            self.type = .agentSessionInputToolResult
        }

        private init(type: OpenAI.SessionInputParamAgentSessionInputToolResult.TypeValue, turnId: String, callId: String, success: Bool, output: OpenAI.FunctionCallOutputParam?, error: String?) {
            self.type = type
            self.turnId = turnId
            self.callId = callId
            self.success = success
            self.output = output
            self.error = error
        }
    }
}

extension OpenAI.SessionInputParamAgentSessionInputToolResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionInputParamAgentSessionInputToolResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionInputToolResult = "agent.session.input.tool_result"
    }
}
