public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogProb: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var logprob: Double
        public var bytes: [Int64]
        public var topLogprobs: [OpenAI.TopLogProb]

        public init(token: String, logprob: Double, bytes: [Int64], topLogprobs: [OpenAI.TopLogProb]) {
            self.token = token
            self.logprob = logprob
            self.bytes = bytes
            self.topLogprobs = topLogprobs
        }
    }
}
