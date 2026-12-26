public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum AssistantTextParam: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.SessionTextParam)
        indirect case list([OpenAI.SessionOutputTextParamOutputText])
        case other(JSON)
    }
}

extension OpenAI.AssistantTextParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true { return .any(try OpenAI.SessionTextParam.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.SessionOutputTextParamOutputText.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try OpenAI.SessionTextParam.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.SessionOutputTextParamOutputText.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
