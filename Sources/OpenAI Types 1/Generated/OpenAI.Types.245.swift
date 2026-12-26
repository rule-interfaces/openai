public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseLogProb: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var logprob: Double
        public var topLogprobs: [OpenAI.BetaResponseLogProb.TopLogprobs]?

        public init(token: String, logprob: Double, topLogprobs: [OpenAI.BetaResponseLogProb.TopLogprobs]? = nil) {
            self.token = token
            self.logprob = logprob
            self.topLogprobs = topLogprobs
        }
    }
}

extension OpenAI.BetaResponseLogProb {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopLogprobs: Hashable, Sendable, JSON.Coded {
        public var token: String?
        public var logprob: Double?

        public init(token: String? = nil, logprob: Double? = nil) {
            self.token = token
            self.logprob = logprob
        }
    }
}
