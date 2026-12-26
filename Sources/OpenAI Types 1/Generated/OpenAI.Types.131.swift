public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestFunctionMessage: Hashable, Sendable, JSON.Coded {
        public let role: OpenAI.ChatCompletionRequestFunctionMessage.Role
        public var name: String
        public var content: String?

        public init(name: String, content: String? = nil) {
            self.name = name
            self.content = content
            self.role = .function
        }

        private init(role: OpenAI.ChatCompletionRequestFunctionMessage.Role, name: String, content: String?) {
            self.role = role
            self.name = name
            self.content = content
        }
    }
}

extension OpenAI.ChatCompletionRequestFunctionMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionRequestFunctionMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
