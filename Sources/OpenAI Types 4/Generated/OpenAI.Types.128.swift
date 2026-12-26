public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionBudgetConsumedPercentage: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionBudgetConsumedPercentage.TypeValue
        public var eventId: String
        public var sessionId: String
        public var thresholdPercentage: Int64
        public var spendControl: OpenAI.SessionBudgetPercentageSpendControlResource
        public var obfuscation: String?

        public init(eventId: String, sessionId: String, thresholdPercentage: Int64, spendControl: OpenAI.SessionBudgetPercentageSpendControlResource, obfuscation: String? = nil) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.thresholdPercentage = thresholdPercentage
            self.spendControl = spendControl
            self.obfuscation = obfuscation
            self.type = .agentSessionBudgetConsumedPercentage
        }

        private init(
            type: OpenAI.SessionEventAgentSessionBudgetConsumedPercentage.TypeValue,
            eventId: String,
            sessionId: String,
            thresholdPercentage: Int64,
            spendControl: OpenAI.SessionBudgetPercentageSpendControlResource,
            obfuscation: String?
        ) {
            self.type = type
            self.eventId = eventId
            self.sessionId = sessionId
            self.thresholdPercentage = thresholdPercentage
            self.spendControl = spendControl
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionBudgetConsumedPercentage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionBudgetConsumedPercentage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionBudgetConsumedPercentage = "agent.session.budget_consumed_percentage"
    }
}
