public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCompactionTriggerItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCompactionTriggerItemParam.TypeValue
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?

        public init(agent: OpenAI.BetaAgentTagParam? = nil, id: String? = nil) {
            self.agent = agent
            self.id = id
            self.type = .compactionTrigger
        }

        private init(type: OpenAI.BetaCompactionTriggerItemParam.TypeValue, agent: OpenAI.BetaAgentTagParam?, id: String?) {
            self.type = type
            self.agent = agent
            self.id = id
        }
    }
}

extension OpenAI.BetaCompactionTriggerItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCompactionTriggerItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compactionTrigger = "compaction_trigger"
    }
}
