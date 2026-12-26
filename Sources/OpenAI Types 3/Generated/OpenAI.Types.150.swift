public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ChatCompletionRequestMessageContentPartText.TypeValue
        public var text: String
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(text: String, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .text
        }

        private init(type: OpenAI.ChatCompletionRequestMessageContentPartText.TypeValue, text: String, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?) {
            self.type = type
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionRequestMessageContentPartText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
