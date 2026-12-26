import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSAMCategoryAppliedInputTypes: Hashable, Sendable, JSON.Coded {
        @Named("likely-csam")
        public var likelyCsam: [String]
        @Named("likely-csam/gen-ai")
        public var likelyCsamGenAi: [String]

        public init(likelyCsam: [String], likelyCsamGenAi: [String]) {
            self.likelyCsam = likelyCsam
            self.likelyCsamGenAi = likelyCsamGenAi
        }
    }
}
