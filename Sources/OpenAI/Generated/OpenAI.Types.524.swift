public import JSON

extension OpenAI {
    public enum DecisionInputContent: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.DecisionInputContent.List])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.DecisionInputContent.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.DecisionInputContent.List.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.DecisionInputContent {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case decisionInputText(OpenAI.DecisionInputText)
        indirect case decisionInputImage(OpenAI.DecisionInputImage)
        indirect case decisionInputJson(OpenAI.DecisionInputJson)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .decisionInputText(try OpenAI.DecisionInputText.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .decisionInputImage(try OpenAI.DecisionInputImage.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_json") { return .decisionInputJson(try OpenAI.DecisionInputJson.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .decisionInputText(let value): try OpenAI.DecisionInputText.coder.json(value)
                    case .decisionInputImage(let value): try OpenAI.DecisionInputImage.coder.json(value)
                    case .decisionInputJson(let value): try OpenAI.DecisionInputJson.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
