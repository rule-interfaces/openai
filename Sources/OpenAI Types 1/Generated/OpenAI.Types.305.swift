public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaHybridSearchOptions: Hashable, Sendable, JSON.Coded {
        public var embeddingWeight: Double
        public var textWeight: Double

        public init(embeddingWeight: Double, textWeight: Double) {
            self.embeddingWeight = embeddingWeight
            self.textWeight = textWeight
        }
    }
}
