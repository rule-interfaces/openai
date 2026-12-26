public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCompoundFilter: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.BetaCompoundFilter.TypeValue
        public var filters: [OpenAI.BetaCompoundFilter.Filters]

        public init(type: OpenAI.BetaCompoundFilter.TypeValue, filters: [OpenAI.BetaCompoundFilter.Filters]) {
            self.type = type
            self.filters = filters
        }
    }
}

extension OpenAI.BetaCompoundFilter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaCompoundFilter.Filters {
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

extension OpenAI.BetaCompoundFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension OpenAI.BetaCompoundFilter {
    public enum Filters: Hashable, Sendable, JSON.Coded {
        indirect case betaComparisonFilter(OpenAI.BetaComparisonFilter)
        indirect case betaCompoundFilter(OpenAI.BetaCompoundFilter)
        case other(JSON)
    }
}
