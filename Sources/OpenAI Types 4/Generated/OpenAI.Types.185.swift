import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputSystemMessage: Hashable, Sendable, JSON.Coded {
        public let role: OpenAI.DecisionInputSystemMessage.Role
        public var content: OpenAI.DecisionInputDeveloperContent
        @Absent(OpenAI.DecisionInputSystemMessage.TypeValue.message)
        public let type: OpenAI.DecisionInputSystemMessage.TypeValue

        public init(content: OpenAI.DecisionInputDeveloperContent) {
            self.content = content
            self.role = .system
            self.type = .message
        }

        private init(role: OpenAI.DecisionInputSystemMessage.Role, content: OpenAI.DecisionInputDeveloperContent, type: OpenAI.DecisionInputSystemMessage.TypeValue) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}

extension OpenAI.DecisionInputSystemMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputSystemMessage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputSystemMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension OpenAI.DecisionInputSystemMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}
