public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputParamAgentSessionInputCancel: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionInputParamAgentSessionInputCancel.TypeValue

        public init() {
            self.type = .agentSessionInputCancel
        }

        private init(type: OpenAI.SessionInputParamAgentSessionInputCancel.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.SessionInputParamAgentSessionInputCancel.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionInputParamAgentSessionInputCancel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionInputCancel = "agent.session.input.cancel"
    }
}
