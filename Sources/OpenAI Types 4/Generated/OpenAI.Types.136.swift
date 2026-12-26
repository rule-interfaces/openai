public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum BetaFilters: Hashable, Sendable, JSON.Coded {
        indirect case betaComparisonFilter(OpenAI.BetaComparisonFilter)
        indirect case betaCompoundFilter(OpenAI.BetaCompoundFilter)
        case other(JSON)
    }
}

extension OpenAI.BetaFilters {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["type", "key", "value"]) { return .betaComparisonFilter(try OpenAI.BetaComparisonFilter.coder.parse(json: json)) }
                if json.isObject && OpenAI.has(json, ["type", "filters"]) { return .betaCompoundFilter(try OpenAI.BetaCompoundFilter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaComparisonFilter(let value): try OpenAI.BetaComparisonFilter.coder.json(value)
                case .betaCompoundFilter(let value): try OpenAI.BetaCompoundFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
