public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRunOutputItemResult: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var score: Double
        public var passed: Bool
        public var type: String?
        public var sample: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(name: String, score: Double, passed: Bool, type: String? = nil, sample: JSON? = nil, additional: [String: JSON] = [:]) {
            self.name = name
            self.score = score
            self.passed = passed
            self.type = type
            self.sample = sample
            self.additional = additional
        }
    }
}
