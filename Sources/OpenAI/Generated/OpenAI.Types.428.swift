public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeySpendLimitEnforcementBody: Hashable, Sendable, JSON.Coded {
        public var status: OpenAI.ApiKeySpendLimitEnforcementBody.Status

        public init(status: OpenAI.ApiKeySpendLimitEnforcementBody.Status) {
            self.status = status
        }
    }
}

extension OpenAI.ApiKeySpendLimitEnforcementBody {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inactive
        case enforcing
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "inactive": .inactive
                case "enforcing": .enforcing
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inactive: "inactive"
            case .enforcing: "enforcing"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    public enum SpendLimitEnforcementStatus: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.SpendLimitEnforcementStatus.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString && [.string("inactive"), .string("enforcing")].contains(json) { return .choice(try OpenAI.SpendLimitEnforcementStatus.Choice.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.SpendLimitEnforcementStatus.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.SpendLimitEnforcementStatus {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inactive
        case enforcing
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "inactive": .inactive
                case "enforcing": .enforcing
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inactive: "inactive"
            case .enforcing: "enforcing"
            case .other(let value): value
            }
        }
    }
}
