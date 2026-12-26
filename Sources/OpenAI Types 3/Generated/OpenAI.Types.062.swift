public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompoundFilter: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.CompoundFilter.TypeValue
        public var filters: [OpenAI.CompoundFilter.Filters]

        public init(type: OpenAI.CompoundFilter.TypeValue, filters: [OpenAI.CompoundFilter.Filters]) {
            self.type = type
            self.filters = filters
        }
    }
}

extension OpenAI.CompoundFilter.TypeValue {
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

extension OpenAI.CompoundFilter.Filters {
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

extension OpenAI.CompoundFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension OpenAI.CompoundFilter {
    public enum Filters: Hashable, Sendable, JSON.Coded {
        indirect case comparisonFilter(OpenAI.ComparisonFilter)
        indirect case compoundFilter(OpenAI.CompoundFilter)
        case other(JSON)
    }
}
