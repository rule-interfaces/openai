public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum Filters: Hashable, Sendable, JSON.Coded {
        indirect case comparisonFilter(OpenAI.ComparisonFilter)
        indirect case compoundFilter(OpenAI.CompoundFilter)
        case other(JSON)
    }
}

extension OpenAI.Filters {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["type", "key", "value"]) { return .comparisonFilter(try OpenAI.ComparisonFilter.coder.parse(json: json)) }
                if json.isObject && OpenAI.has(json, ["type", "filters"]) { return .compoundFilter(try OpenAI.CompoundFilter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .comparisonFilter(let value): try OpenAI.ComparisonFilter.coder.json(value)
                case .compoundFilter(let value): try OpenAI.CompoundFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
