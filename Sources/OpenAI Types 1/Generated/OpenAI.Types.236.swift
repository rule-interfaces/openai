public import JSON

extension OpenAI {
    public enum BetaMisalignmentErrorType: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.BetaMisalignmentErrorType.Choice)
        case other(JSON)
    }
}

extension OpenAI.BetaMisalignmentErrorType.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "potentially_unintended_data_transfer": .potentiallyUnintendedDataTransfer
            case "potentially_unintended_data_access": .potentiallyUnintendedDataAccess
            case "potentially_unintended_destructive_activity": .potentiallyUnintendedDestructiveActivity
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .potentiallyUnintendedDataTransfer: "potentially_unintended_data_transfer"
        case .potentiallyUnintendedDataAccess: "potentially_unintended_data_access"
        case .potentiallyUnintendedDestructiveActivity: "potentially_unintended_destructive_activity"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension OpenAI.BetaMisalignmentErrorType {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("potentially_unintended_data_transfer"),
                        .string("potentially_unintended_data_access"),
                        .string("potentially_unintended_destructive_activity"),
                        .string("other"),
                    ].contains(json)
                {
                    return .choice(try OpenAI.BetaMisalignmentErrorType.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.BetaMisalignmentErrorType.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaMisalignmentErrorType {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case potentiallyUnintendedDataTransfer
        case potentiallyUnintendedDataAccess
        case potentiallyUnintendedDestructiveActivity
        case other
        case otherValue(String)
    }
}
