public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionModerationResults: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ChatCompletionModerationResults.TypeValue
        public var model: String
        public var results: [OpenAI.ModerationResultBody]

        public init(model: String, results: [OpenAI.ModerationResultBody]) {
            self.model = model
            self.results = results
            self.type = .moderationResults
        }

        private init(type: OpenAI.ChatCompletionModerationResults.TypeValue, model: String, results: [OpenAI.ModerationResultBody]) {
            self.type = type
            self.model = model
            self.results = results
        }
    }
}

extension OpenAI.ChatCompletionModerationResults.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionModerationResults {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case moderationResults = "moderation_results"
    }
}
