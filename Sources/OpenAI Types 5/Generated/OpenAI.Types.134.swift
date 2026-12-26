public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI {
    public enum OutputContent: Hashable, Sendable, JSON.Coded {
        indirect case outputTextContent(OpenAI.OutputTextContent)
        indirect case refusalContent(OpenAI.RefusalContent)
        indirect case reasoningTextContent(OpenAI.ReasoningTextContent)
        case other(JSON)
    }
}

extension OpenAI.OutputContent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_text") { return .outputTextContent(try OpenAI.OutputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("refusal") { return .refusalContent(try OpenAI.RefusalContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning_text") { return .reasoningTextContent(try OpenAI.ReasoningTextContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .outputTextContent(let value): try OpenAI.OutputTextContent.coder.json(value)
                case .refusalContent(let value): try OpenAI.RefusalContent.coder.json(value)
                case .reasoningTextContent(let value): try OpenAI.ReasoningTextContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
