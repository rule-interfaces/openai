public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum PersonalityEnum: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.PersonalityEnum.Choice)
        case other(JSON)
    }
}

extension OpenAI.PersonalityEnum.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "friendly": .friendly
            case "pragmatic": .pragmatic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .friendly: "friendly"
        case .pragmatic: "pragmatic"
        case .other(let value): value
        }
    }
}

extension OpenAI.PersonalityEnum {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString && [.string("friendly"), .string("pragmatic")].contains(json) { return .choice(try OpenAI.PersonalityEnum.Choice.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.PersonalityEnum.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.PersonalityEnum {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case friendly
        case pragmatic
        case other(String)
    }
}
