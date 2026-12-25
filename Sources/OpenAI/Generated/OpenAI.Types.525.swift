public import JSON

extension OpenAI {
    public enum DecisionInputDeveloperContent: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.DecisionInputText])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.DecisionInputText.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.DecisionInputText.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    public enum DecisionInputAssistantContent: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.DecisionInputAssistantContent.List])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.DecisionInputAssistantContent.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.DecisionInputAssistantContent.List.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.DecisionInputAssistantContent {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case decisionInputOutputText(OpenAI.DecisionInputOutputText)
        indirect case decisionInputRefusal(OpenAI.DecisionInputRefusal)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("output_text") { return .decisionInputOutputText(try OpenAI.DecisionInputOutputText.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("refusal") { return .decisionInputRefusal(try OpenAI.DecisionInputRefusal.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .decisionInputOutputText(let value): try OpenAI.DecisionInputOutputText.coder.json(value)
                    case .decisionInputRefusal(let value): try OpenAI.DecisionInputRefusal.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
