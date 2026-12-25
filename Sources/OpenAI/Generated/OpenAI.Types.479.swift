public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaHybridSearchOptions: Hashable, Sendable, JSON.Coded {
        public var embeddingWeight: Double
        public var textWeight: Double

        public init(embeddingWeight: Double, textWeight: Double) {
            self.embeddingWeight = embeddingWeight
            self.textWeight = textWeight
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComparisonFilter: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.BetaComparisonFilter.TypeValue
        public var key: String
        public var value: OpenAI.BetaComparisonFilter.Value

        public init(type: OpenAI.BetaComparisonFilter.TypeValue, key: String, value: OpenAI.BetaComparisonFilter.Value) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension OpenAI.BetaComparisonFilter.Value {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .number(let value): try Double.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.BetaComparisonFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case eq
        case ne
        case gt
        case gte
        case lt
        case lte
        case `in`
        case nin
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "eq": .eq
                case "ne": .ne
                case "gt": .gt
                case "gte": .gte
                case "lt": .lt
                case "lte": .lte
                case "in": .`in`
                case "nin": .nin
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .eq: "eq"
            case .ne: "ne"
            case .gt: "gt"
            case .gte: "gte"
            case .lt: "lt"
            case .lte: "lte"
            case .`in`: "in"
            case .nin: "nin"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.BetaComparisonFilter {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([OpenAI.BetaComparisonFilter.Value.List])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.BetaComparisonFilter.Value.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .number(let value): try Double.coder.json(value)
                    case .flag(let value): try Bool.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.BetaComparisonFilter.Value.List.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
