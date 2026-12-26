public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionAllowedToolsChoice: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ChatCompletionAllowedToolsChoice.TypeValue
        public var allowedTools: OpenAI.ChatCompletionAllowedTools

        public init(allowedTools: OpenAI.ChatCompletionAllowedTools) {
            self.allowedTools = allowedTools
            self.type = .allowedTools
        }

        private init(type: OpenAI.ChatCompletionAllowedToolsChoice.TypeValue, allowedTools: OpenAI.ChatCompletionAllowedTools) {
            self.type = type
            self.allowedTools = allowedTools
        }
    }
}

extension OpenAI.ChatCompletionAllowedToolsChoice.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionAllowedToolsChoice {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowedTools = "allowed_tools"
    }
}
