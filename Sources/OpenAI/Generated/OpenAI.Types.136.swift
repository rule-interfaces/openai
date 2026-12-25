public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteVectorStoreResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deleted: Bool
        public var object: String

        public init(id: String, deleted: Bool, object: String) {
            self.id = id
            self.deleted = deleted
            self.object = object
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComparisonFilter: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.ComparisonFilter.TypeValue
        public var key: String
        public var value: OpenAI.ComparisonFilter.Value

        public init(type: OpenAI.ComparisonFilter.TypeValue, key: String, value: OpenAI.ComparisonFilter.Value) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension OpenAI.ComparisonFilter.Value {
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

extension OpenAI.ComparisonFilter {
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

extension OpenAI.ComparisonFilter {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([OpenAI.ComparisonFilter.Value.List])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.ComparisonFilter.Value.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .number(let value): try Double.coder.json(value)
                    case .flag(let value): try Bool.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.ComparisonFilter.Value.List.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
