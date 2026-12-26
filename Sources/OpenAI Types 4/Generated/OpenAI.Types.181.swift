import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputUserMessage: Hashable, Sendable, JSON.Coded {
        public let role: OpenAI.DecisionInputUserMessage.Role
        public var content: OpenAI.DecisionInputContent
        @Absent(OpenAI.DecisionInputUserMessage.TypeValue.message)
        public let type: OpenAI.DecisionInputUserMessage.TypeValue

        public init(content: OpenAI.DecisionInputContent) {
            self.content = content
            self.role = .user
            self.type = .message
        }

        private init(role: OpenAI.DecisionInputUserMessage.Role, content: OpenAI.DecisionInputContent, type: OpenAI.DecisionInputUserMessage.TypeValue) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}

extension OpenAI.DecisionInputUserMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputUserMessage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputUserMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension OpenAI.DecisionInputUserMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}
