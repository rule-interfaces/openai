public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSAMModerationResult: Hashable, Sendable, JSON.Coded {
        public var flagged: Bool
        public var categories: OpenAI.CSAMCategoryFlags
        public var categoryScores: OpenAI.CSAMCategoryScores
        public var categoryAppliedInputTypes: OpenAI.CSAMCategoryAppliedInputTypes

        public init(flagged: Bool, categories: OpenAI.CSAMCategoryFlags, categoryScores: OpenAI.CSAMCategoryScores, categoryAppliedInputTypes: OpenAI.CSAMCategoryAppliedInputTypes) {
            self.flagged = flagged
            self.categories = categories
            self.categoryScores = categoryScores
            self.categoryAppliedInputTypes = categoryAppliedInputTypes
        }
    }
}
