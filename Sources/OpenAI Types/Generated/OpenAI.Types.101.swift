public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionsDelegationParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveDecisionsDelegationParam.TypeValue
        public var decisions: OpenAI.LiveDecisionsSettingsInputParam
        public var acknowledgementDelayMs: Int64?

        public init(decisions: OpenAI.LiveDecisionsSettingsInputParam, acknowledgementDelayMs: Int64? = nil) {
            self.decisions = decisions
            self.acknowledgementDelayMs = acknowledgementDelayMs
            self.type = .decisions
        }

        private init(type: OpenAI.LiveDecisionsDelegationParam.TypeValue, decisions: OpenAI.LiveDecisionsSettingsInputParam, acknowledgementDelayMs: Int64?) {
            self.type = type
            self.decisions = decisions
            self.acknowledgementDelayMs = acknowledgementDelayMs
        }
    }
}

extension OpenAI.LiveDecisionsDelegationParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveDecisionsDelegationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case decisions
    }
}
