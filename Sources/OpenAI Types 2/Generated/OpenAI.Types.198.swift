public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum SpendLimitCurrency: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case usd(String)
        case other(JSON)
    }
}

extension OpenAI.SpendLimitCurrency {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString && [.string("USD")].contains(json) { return .usd(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .usd(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
