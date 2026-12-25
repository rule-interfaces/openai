public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActiveStatus: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LockedStatus: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var reason: String?

        public init(type: String, reason: String? = nil) {
            self.type = type
            self.reason = reason
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClosedStatus: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var reason: String?

        public init(type: String, reason: String? = nil) {
            self.type = type
            self.reason = reason
        }
    }
}

extension OpenAI {
    public enum DecisionInputMessage: Hashable, Sendable, JSON.Coded {
        indirect case decisionInputUserMessage(OpenAI.DecisionInputUserMessage)
        indirect case decisionInputDeveloperMessage(OpenAI.DecisionInputDeveloperMessage)
        indirect case decisionInputSystemMessage(OpenAI.DecisionInputSystemMessage)
        indirect case decisionInputAssistantMessage(OpenAI.DecisionInputAssistantMessage)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["role"] == .string("user") { return .decisionInputUserMessage(try OpenAI.DecisionInputUserMessage.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("developer") { return .decisionInputDeveloperMessage(try OpenAI.DecisionInputDeveloperMessage.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("system") { return .decisionInputSystemMessage(try OpenAI.DecisionInputSystemMessage.coder.parse(json: json)) }
                    if json.isObject && json["role"] == .string("assistant") { return .decisionInputAssistantMessage(try OpenAI.DecisionInputAssistantMessage.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .decisionInputUserMessage(let value): try OpenAI.DecisionInputUserMessage.coder.json(value)
                    case .decisionInputDeveloperMessage(let value): try OpenAI.DecisionInputDeveloperMessage.coder.json(value)
                    case .decisionInputSystemMessage(let value): try OpenAI.DecisionInputSystemMessage.coder.json(value)
                    case .decisionInputAssistantMessage(let value): try OpenAI.DecisionInputAssistantMessage.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
