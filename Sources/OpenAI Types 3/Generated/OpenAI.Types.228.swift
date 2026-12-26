public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum DecisionInputToolOutputContent: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.DecisionInputToolOutputContent.List])
        case other(JSON)
    }
}

extension OpenAI.DecisionInputToolOutputContent.List {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .decisionInputText(try OpenAI.DecisionInputText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .decisionInputImage(try OpenAI.DecisionInputImage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .decisionInputText(let value): try OpenAI.DecisionInputText.coder.json(value)
                case .decisionInputImage(let value): try OpenAI.DecisionInputImage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.DecisionInputToolOutputContent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.DecisionInputToolOutputContent.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.DecisionInputToolOutputContent.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.DecisionInputToolOutputContent {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case decisionInputText(OpenAI.DecisionInputText)
        indirect case decisionInputImage(OpenAI.DecisionInputImage)
        case other(JSON)
    }
}
