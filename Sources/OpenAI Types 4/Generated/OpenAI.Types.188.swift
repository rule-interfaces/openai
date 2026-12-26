import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputMessageParam: Hashable, Sendable, JSON.Coded {
        @Absent(OpenAI.InputMessageParam.TypeValue.message)
        public let type: OpenAI.InputMessageParam.TypeValue
        public let role: OpenAI.InputMessageParam.Role
        public var content: [OpenAI.InputContentParam]

        public init(content: [OpenAI.InputContentParam]) {
            self.content = content
            self.type = .message
            self.role = .user
        }

        private init(type: OpenAI.InputMessageParam.TypeValue, role: OpenAI.InputMessageParam.Role, content: [OpenAI.InputContentParam]) {
            self.type = type
            self.role = role
            self.content = content
        }
    }
}

extension OpenAI.InputMessageParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputMessageParam.Role {
    public var description: String { rawValue }
}

extension OpenAI.InputMessageParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.InputMessageParam {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
