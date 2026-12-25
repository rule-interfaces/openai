public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveResponsesDelegationUpdateParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var acknowledgementDelayMs: Int64?
        public var responses: OpenAI.LiveResponsesDelegationSettingsUpdateInputParam?

        public init(type: String, acknowledgementDelayMs: Int64? = nil, responses: OpenAI.LiveResponsesDelegationSettingsUpdateInputParam? = nil) {
            self.type = type
            self.acknowledgementDelayMs = acknowledgementDelayMs
            self.responses = responses
        }
    }
}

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
