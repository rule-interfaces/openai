public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum SpendLimitEnforcementStatus: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.SpendLimitEnforcementStatus.Choice)
        case other(JSON)
    }
}

extension OpenAI.SpendLimitEnforcementStatus.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inactive": .inactive
            case "enforcing": .enforcing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inactive: "inactive"
        case .enforcing: "enforcing"
        case .other(let value): value
        }
    }
}

extension OpenAI.SpendLimitEnforcementStatus {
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

extension OpenAI.SpendLimitEnforcementStatus {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inactive
        case enforcing
        case other(String)
    }
}
