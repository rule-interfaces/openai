import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputDeveloperMessage: Hashable, Sendable, JSON.Coded {
        public let role: OpenAI.DecisionInputDeveloperMessage.Role
        public var content: OpenAI.DecisionInputDeveloperContent
        @Absent(OpenAI.DecisionInputDeveloperMessage.TypeValue.message)
        public let type: OpenAI.DecisionInputDeveloperMessage.TypeValue

        public init(content: OpenAI.DecisionInputDeveloperContent) {
            self.content = content
            self.role = .developer
            self.type = .message
        }

        private init(role: OpenAI.DecisionInputDeveloperMessage.Role, content: OpenAI.DecisionInputDeveloperContent, type: OpenAI.DecisionInputDeveloperMessage.TypeValue) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}

extension OpenAI.DecisionInputDeveloperMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputDeveloperMessage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputDeveloperMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case developer
    }
}

extension OpenAI.DecisionInputDeveloperMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}
