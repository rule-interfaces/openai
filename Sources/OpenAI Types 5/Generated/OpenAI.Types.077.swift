public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    public enum DecisionInputMessage: Hashable, Sendable, JSON.Coded {
        indirect case decisionInputUserMessage(OpenAI.DecisionInputUserMessage)
        indirect case decisionInputDeveloperMessage(OpenAI.DecisionInputDeveloperMessage)
        indirect case decisionInputSystemMessage(OpenAI.DecisionInputSystemMessage)
        indirect case decisionInputAssistantMessage(OpenAI.DecisionInputAssistantMessage)
        case other(JSON)
    }
}

extension OpenAI.DecisionInputMessage {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["role"] == .string("user") && json["type"] == .string("message") {
                    return .decisionInputUserMessage(try OpenAI.DecisionInputUserMessage.coder.parse(json: json))
                }
                if json.isObject && json["role"] == .string("developer") && json["type"] == .string("message") {
                    return .decisionInputDeveloperMessage(try OpenAI.DecisionInputDeveloperMessage.coder.parse(json: json))
                }
                if json.isObject && json["role"] == .string("system") && json["type"] == .string("message") {
                    return .decisionInputSystemMessage(try OpenAI.DecisionInputSystemMessage.coder.parse(json: json))
                }
                if json.isObject && json["role"] == .string("assistant") && json["type"] == .string("message") {
                    return .decisionInputAssistantMessage(try OpenAI.DecisionInputAssistantMessage.coder.parse(json: json))
                }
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
