public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    public enum BetaOutputMessageContent: Hashable, Sendable, JSON.Coded {
        indirect case betaOutputTextContent(OpenAI.BetaOutputTextContent)
        indirect case betaRefusalContent(OpenAI.BetaRefusalContent)
        case other(JSON)
    }
}

extension OpenAI.BetaOutputMessageContent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_text") { return .betaOutputTextContent(try OpenAI.BetaOutputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("refusal") { return .betaRefusalContent(try OpenAI.BetaRefusalContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaOutputTextContent(let value): try OpenAI.BetaOutputTextContent.coder.json(value)
                case .betaRefusalContent(let value): try OpenAI.BetaRefusalContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
