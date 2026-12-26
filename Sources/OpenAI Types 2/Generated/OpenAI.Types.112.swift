public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum ReasoningModeEnum: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.ReasoningModeEnum.Choice)
        case other(JSON)
    }
}

extension OpenAI.ReasoningModeEnum.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "pro": .pro
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .pro: "pro"
        case .other(let value): value
        }
    }
}

extension OpenAI.ReasoningModeEnum {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString && [.string("standard"), .string("pro")].contains(json) { return .choice(try OpenAI.ReasoningModeEnum.Choice.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.ReasoningModeEnum.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ReasoningModeEnum {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case pro
        case other(String)
    }
}
