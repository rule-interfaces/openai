public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaAgentTagParam: Hashable, Sendable, JSON.Coded {
        public var agentName: String

        public init(agentName: String) {
            self.agentName = agentName
        }
    }
}
