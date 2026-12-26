public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionTokenLogprob: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var logprob: Double
        public var topLogprobs: [OpenAI.ChatCompletionTokenLogprob.TopLogprobs]
        public var bytes: [Int64]?

        public init(token: String, logprob: Double, topLogprobs: [OpenAI.ChatCompletionTokenLogprob.TopLogprobs], bytes: [Int64]? = nil) {
            self.token = token
            self.logprob = logprob
            self.topLogprobs = topLogprobs
            self.bytes = bytes
        }
    }
}

extension OpenAI.ChatCompletionTokenLogprob {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopLogprobs: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var logprob: Double
        public var bytes: [Int64]?

        public init(token: String, logprob: Double, bytes: [Int64]? = nil) {
            self.token = token
            self.logprob = logprob
            self.bytes = bytes
        }
    }
}
