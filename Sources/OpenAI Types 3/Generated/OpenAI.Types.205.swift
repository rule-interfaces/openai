public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCompactionSummaryItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCompactionSummaryItemParam.TypeValue
        public var encryptedContent: String
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?

        public init(encryptedContent: String, agent: OpenAI.BetaAgentTagParam? = nil, id: String? = nil) {
            self.encryptedContent = encryptedContent
            self.agent = agent
            self.id = id
            self.type = .compaction
        }

        private init(type: OpenAI.BetaCompactionSummaryItemParam.TypeValue, encryptedContent: String, agent: OpenAI.BetaAgentTagParam?, id: String?) {
            self.type = type
            self.encryptedContent = encryptedContent
            self.agent = agent
            self.id = id
        }
    }
}

extension OpenAI.BetaCompactionSummaryItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCompactionSummaryItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compaction
    }
}
