public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputParamAgentSessionInputClearOutcome: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionInputParamAgentSessionInputClearOutcome.TypeValue

        public init() {
            self.type = .agentSessionInputClearOutcome
        }

        private init(type: OpenAI.SessionInputParamAgentSessionInputClearOutcome.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.SessionInputParamAgentSessionInputClearOutcome.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionInputParamAgentSessionInputClearOutcome {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionInputClearOutcome = "agent.session.input.clear_outcome"
    }
}
