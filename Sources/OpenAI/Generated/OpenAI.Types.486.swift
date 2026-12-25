public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaImageGenToolCallError: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var message: String
        public var code: String?
        public var param: String?
        public var moderationDetails: OpenAI.BetaImageGenToolCallModerationDetails?

        public init(type: String, message: String, code: String? = nil, param: String? = nil, moderationDetails: OpenAI.BetaImageGenToolCallModerationDetails? = nil) {
            self.type = type
            self.message = message
            self.code = code
            self.param = param
            self.moderationDetails = moderationDetails
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaSvgUsage: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var totalTokens: Int64
        public var reasoningTokens: Int64

        public init(model: String, inputTokens: Int64, outputTokens: Int64, totalTokens: Int64, reasoningTokens: Int64) {
            self.model = model
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.totalTokens = totalTokens
            self.reasoningTokens = reasoningTokens
        }
    }
}
