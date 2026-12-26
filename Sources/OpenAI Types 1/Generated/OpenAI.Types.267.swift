import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSAMCategoryScores: Hashable, Sendable, JSON.Coded {
        @Named("likely-csam")
        public var likelyCsam: Double
        @Named("likely-csam/gen-ai")
        public var likelyCsamGenAi: Double

        public init(likelyCsam: Double, likelyCsamGenAi: Double) {
            self.likelyCsam = likelyCsam
            self.likelyCsamGenAi = likelyCsamGenAi
        }
    }
}
