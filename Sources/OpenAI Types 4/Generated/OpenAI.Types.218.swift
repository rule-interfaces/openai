public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum FunctionCallOutputResource: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.InputContentResource])
        case other(JSON)
    }
}

extension OpenAI.FunctionCallOutputResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.InputContentResource.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.InputContentResource.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
