public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum BetaModelIdsCompaction: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.BetaModelIdsResponses)
        indirect case text(String)
        case other(JSON)
    }
}

extension OpenAI.BetaModelIdsCompaction {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true { return .any(try OpenAI.BetaModelIdsResponses.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try OpenAI.BetaModelIdsResponses.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
