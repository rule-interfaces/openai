import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionMessageParamUser: Hashable, Sendable, JSON.Coded {
        public let role: OpenAI.SessionMessageParamUser.Role
        @Absent(OpenAI.SessionMessageParamUser.TypeValue.message)
        public let type: OpenAI.SessionMessageParamUser.TypeValue
        public var content: OpenAI.SessionMessageParamUser.Content

        public init(content: OpenAI.SessionMessageParamUser.Content) {
            self.content = content
            self.role = .user
            self.type = .message
        }

        private init(role: OpenAI.SessionMessageParamUser.Role, type: OpenAI.SessionMessageParamUser.TypeValue, content: OpenAI.SessionMessageParamUser.Content) {
            self.role = role
            self.type = type
            self.content = content
        }
    }
}

extension OpenAI.SessionMessageParamUser.Role {
    public var description: String { rawValue }
}

extension OpenAI.SessionMessageParamUser.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionMessageParamUser.Content {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.InputContentParam.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.InputContentParam.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.SessionMessageParamUser {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension OpenAI.SessionMessageParamUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension OpenAI.SessionMessageParamUser {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.InputContentParam])
        case other(JSON)
    }
}
