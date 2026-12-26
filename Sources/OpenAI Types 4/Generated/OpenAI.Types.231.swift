public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputMessageResource2: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InputMessageResource2.TypeValue
        public let role: OpenAI.InputMessageResource2.Role
        public var content: [OpenAI.InputContentResource]

        public init(content: [OpenAI.InputContentResource]) {
            self.content = content
            self.type = .message
            self.role = .user
        }

        private init(type: OpenAI.InputMessageResource2.TypeValue, role: OpenAI.InputMessageResource2.Role, content: [OpenAI.InputContentResource]) {
            self.type = type
            self.role = role
            self.content = content
        }
    }
}

extension OpenAI.InputMessageResource2.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputMessageResource2.Role {
    public var description: String { rawValue }
}

extension OpenAI.InputMessageResource2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.InputMessageResource2 {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
