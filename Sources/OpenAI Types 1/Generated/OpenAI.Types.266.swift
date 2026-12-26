import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSAMCategoryFlags: Hashable, Sendable, JSON.Coded {
        @Named("likely-csam")
        public var likelyCsam: Bool
        @Named("likely-csam/gen-ai")
        public var likelyCsamGenAi: Bool

        public init(likelyCsam: Bool, likelyCsamGenAi: Bool) {
            self.likelyCsam = likelyCsam
            self.likelyCsamGenAi = likelyCsamGenAi
        }
    }
}
