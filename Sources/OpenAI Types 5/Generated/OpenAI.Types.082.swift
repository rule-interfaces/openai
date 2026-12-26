public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionOutcomeEvaluationCompleted: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionOutcomeEvaluationCompleted.TypeValue
        public var eventId: String
        public var sessionId: String
        public var turnId: String
        public var evaluation: OpenAI.OutcomeEvaluationResource
        public var obfuscation: String?

        public init(eventId: String, sessionId: String, turnId: String, evaluation: OpenAI.OutcomeEvaluationResource, obfuscation: String? = nil) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.turnId = turnId
            self.evaluation = evaluation
            self.obfuscation = obfuscation
            self.type = .agentSessionOutcomeEvaluationCompleted
        }

        private init(
            type: OpenAI.SessionEventAgentSessionOutcomeEvaluationCompleted.TypeValue,
            eventId: String,
            sessionId: String,
            turnId: String,
            evaluation: OpenAI.OutcomeEvaluationResource,
            obfuscation: String?
        ) {
            self.type = type
            self.eventId = eventId
            self.sessionId = sessionId
            self.turnId = turnId
            self.evaluation = evaluation
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionOutcomeEvaluationCompleted.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionOutcomeEvaluationCompleted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionOutcomeEvaluationCompleted = "agent.session.outcome.evaluation.completed"
    }
}
