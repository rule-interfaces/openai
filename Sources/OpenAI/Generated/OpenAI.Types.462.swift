public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolConfigParamAutomations: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolConfigParamMemory: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var storeId: String?
        public var instructions: String?

        public init(type: String, storeId: String? = nil, instructions: String? = nil) {
            self.type = type
            self.storeId = storeId
            self.instructions = instructions
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolConfigParamHistory: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var storeId: String?

        public init(type: String, storeId: String? = nil) {
            self.type = type
            self.storeId = storeId
        }
    }
}

extension OpenAI {
    public enum SessionMessageParam: Hashable, Sendable, JSON.Coded {
        indirect case sessionMessageParamUser(OpenAI.SessionMessageParamUser)
        indirect case sessionMessageParamDeveloper(OpenAI.SessionMessageParamDeveloper)
        indirect case sessionMessageParamAssistant(OpenAI.SessionMessageParamAssistant)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["role"] == .string("user") { return .sessionMessageParamUser(try OpenAI.SessionMessageParamUser.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("developer") { return .sessionMessageParamDeveloper(try OpenAI.SessionMessageParamDeveloper.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("assistant") { return .sessionMessageParamAssistant(try OpenAI.SessionMessageParamAssistant.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .sessionMessageParamUser(let value): try OpenAI.SessionMessageParamUser.coder.json(value)
                    case .sessionMessageParamDeveloper(let value): try OpenAI.SessionMessageParamDeveloper.coder.json(value)
                    case .sessionMessageParamAssistant(let value): try OpenAI.SessionMessageParamAssistant.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
