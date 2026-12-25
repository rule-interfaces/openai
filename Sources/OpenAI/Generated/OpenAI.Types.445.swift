public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnswerResourceChoice: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var choice: OpenAI.ChoiceValueResource
        public var probabilities: [OpenAI.ChoiceProbabilityResource]
        public var confidence: Double
        public var name: String?

        public init(type: String, choice: OpenAI.ChoiceValueResource, probabilities: [OpenAI.ChoiceProbabilityResource], confidence: Double, name: String? = nil) {
            self.type = type
            self.choice = choice
            self.probabilities = probabilities
            self.confidence = confidence
            self.name = name
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnswerResourceScore: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var score: Double
        public var probabilities: [OpenAI.ScoreProbabilityResource]
        public var confidence: Double
        public var name: String?

        public init(type: String, score: Double, probabilities: [OpenAI.ScoreProbabilityResource], confidence: Double, name: String? = nil) {
            self.type = type
            self.score = score
            self.probabilities = probabilities
            self.confidence = confidence
            self.name = name
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnswerResourceRefusal: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String?

        public init(type: String, name: String? = nil) {
            self.type = type
            self.name = name
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputTokensDetailsResource: Hashable, Sendable, JSON.Coded {
        public var cachedTokens: Int64
        public var cacheWriteTokens: Int64

        public init(cachedTokens: Int64, cacheWriteTokens: Int64) {
            self.cachedTokens = cachedTokens
            self.cacheWriteTokens = cacheWriteTokens
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputTokensDetailsResource: Hashable, Sendable, JSON.Coded {
        public var reasoningTokens: Int64

        public init(reasoningTokens: Int64) {
            self.reasoningTokens = reasoningTokens
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationInvocationSourceResourceManual: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
