import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionMessageParamDeveloper: Hashable, Sendable, JSON.Coded {
        public let role: OpenAI.SessionMessageParamDeveloper.Role
        @Absent(OpenAI.SessionMessageParamDeveloper.TypeValue.message)
        public let type: OpenAI.SessionMessageParamDeveloper.TypeValue
        public var content: OpenAI.SessionTextParam

        public init(content: OpenAI.SessionTextParam) {
            self.content = content
            self.role = .developer
            self.type = .message
        }

        private init(role: OpenAI.SessionMessageParamDeveloper.Role, type: OpenAI.SessionMessageParamDeveloper.TypeValue, content: OpenAI.SessionTextParam) {
            self.role = role
            self.type = type
            self.content = content
        }
    }
}

extension OpenAI.SessionMessageParamDeveloper.Role {
    public var description: String { rawValue }
}

extension OpenAI.SessionMessageParamDeveloper.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionMessageParamDeveloper {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case developer
    }
}

extension OpenAI.SessionMessageParamDeveloper {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}
