public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaItemReferenceParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var agent: OpenAI.BetaAgentTagParam?
        public var type: String?

        public init(id: String, agent: OpenAI.BetaAgentTagParam? = nil, type: String? = nil) {
            self.id = id
            self.agent = agent
            self.type = type
        }
    }
}
