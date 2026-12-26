public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    public enum EvalItemContent: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.EvalItemContentItem)
        indirect case list([OpenAI.EvalItemContentItem])
        case other(JSON)
    }
}

extension OpenAI.EvalItemContent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true { return .any(try OpenAI.EvalItemContentItem.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.EvalItemContentItem.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try OpenAI.EvalItemContentItem.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.EvalItemContentItem.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
