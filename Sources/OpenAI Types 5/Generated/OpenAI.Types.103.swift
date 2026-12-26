public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputParamAgentSessionInputMessage: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionInputParamAgentSessionInputMessage.TypeValue
        public var input: [OpenAI.InputMessageParam]

        public init(input: [OpenAI.InputMessageParam]) {
            self.input = input
            self.type = .agentSessionInputMessage
        }

        private init(type: OpenAI.SessionInputParamAgentSessionInputMessage.TypeValue, input: [OpenAI.InputMessageParam]) {
            self.type = type
            self.input = input
        }
    }
}

extension OpenAI.SessionInputParamAgentSessionInputMessage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionInputParamAgentSessionInputMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionInputMessage = "agent.session.input.message"
    }
}
