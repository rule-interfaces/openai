public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseLogProb: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var logprob: Double
        public var topLogprobs: [OpenAI.ResponseLogProb.TopLogprobs]?

        public init(token: String, logprob: Double, topLogprobs: [OpenAI.ResponseLogProb.TopLogprobs]? = nil) {
            self.token = token
            self.logprob = logprob
            self.topLogprobs = topLogprobs
        }
    }
}

extension OpenAI.ResponseLogProb {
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
