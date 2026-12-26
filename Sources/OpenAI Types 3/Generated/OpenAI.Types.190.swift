public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCompactionBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCompactionBody.TypeValue
        public var id: String
        public var encryptedContent: String
        public var agent: OpenAI.BetaAgentTag?
        public var createdBy: String?

        public init(id: String, encryptedContent: String, agent: OpenAI.BetaAgentTag? = nil, createdBy: String? = nil) {
            self.id = id
            self.encryptedContent = encryptedContent
            self.agent = agent
            self.createdBy = createdBy
            self.type = .compaction
        }

        private init(type: OpenAI.BetaCompactionBody.TypeValue, id: String, encryptedContent: String, agent: OpenAI.BetaAgentTag?, createdBy: String?) {
            self.type = type
            self.id = id
            self.encryptedContent = encryptedContent
            self.agent = agent
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.BetaCompactionBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCompactionBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compaction
    }
}
