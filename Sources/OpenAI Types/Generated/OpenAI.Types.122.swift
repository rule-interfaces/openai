public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputParamAgentSessionInputSetOutcome: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionInputParamAgentSessionInputSetOutcome.TypeValue
        public var outcome: OpenAI.OutcomeParams

        public init(outcome: OpenAI.OutcomeParams) {
            self.outcome = outcome
            self.type = .agentSessionInputSetOutcome
        }

        private init(type: OpenAI.SessionInputParamAgentSessionInputSetOutcome.TypeValue, outcome: OpenAI.OutcomeParams) {
            self.type = type
            self.outcome = outcome
        }
    }
}

extension OpenAI.SessionInputParamAgentSessionInputSetOutcome.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionInputParamAgentSessionInputSetOutcome {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionInputSetOutcome = "agent.session.input.set_outcome"
    }
}
