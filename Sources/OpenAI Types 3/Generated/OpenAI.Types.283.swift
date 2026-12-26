public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaLogProb: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var logprob: Double
        public var bytes: [Int64]
        public var topLogprobs: [OpenAI.BetaTopLogProb]

        public init(token: String, logprob: Double, bytes: [Int64], topLogprobs: [OpenAI.BetaTopLogProb]) {
            self.token = token
            self.logprob = logprob
            self.bytes = bytes
            self.topLogprobs = topLogprobs
        }
    }
}
