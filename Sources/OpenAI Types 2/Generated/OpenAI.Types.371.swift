public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum OrganizationCostQuantityUnit: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.OrganizationCostQuantityUnit.Choice)
        case other(JSON)
    }
}

extension OpenAI.OrganizationCostQuantityUnit.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tokens": .tokens
            case "1000_tokens": ._1000Tokens
            case "duration_seconds": .durationSeconds
            case "duration_minutes": .durationMinutes
            case "duration_hours": .durationHours
            case "gibibyte_hours": .gibibyteHours
            case "images": .images
            case "characters": .characters
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tokens: "tokens"
        case ._1000Tokens: "1000_tokens"
        case .durationSeconds: "duration_seconds"
        case .durationMinutes: "duration_minutes"
        case .durationHours: "duration_hours"
        case .gibibyteHours: "gibibyte_hours"
        case .images: "images"
        case .characters: "characters"
        case .other(let value): value
        }
    }
}

extension OpenAI.OrganizationCostQuantityUnit {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("tokens"),
                        .string("1000_tokens"),
                        .string("duration_seconds"),
                        .string("duration_minutes"),
                        .string("duration_hours"),
                        .string("gibibyte_hours"),
                        .string("images"),
                        .string("characters"),
                    ].contains(json)
                {
                    return .choice(try OpenAI.OrganizationCostQuantityUnit.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.OrganizationCostQuantityUnit.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.OrganizationCostQuantityUnit {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tokens
        case _1000Tokens
        case durationSeconds
        case durationMinutes
        case durationHours
        case gibibyteHours
        case images
        case characters
        case other(String)
    }
}
