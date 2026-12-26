public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum ModelIdsLive: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.ModelIdsLive.Choice)
        case other(JSON)
    }
}

extension OpenAI.ModelIdsLive.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gpt-live-1": .gptLiveminusOne
            case "gpt-live-1.1": .gptLiveminusOne1
            case "gpt-live-1.2": .gptLiveminusOne2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gptLiveminusOne: "gpt-live-1"
        case .gptLiveminusOne1: "gpt-live-1.1"
        case .gptLiveminusOne2: "gpt-live-1.2"
        case .other(let value): value
        }
    }
}

extension OpenAI.ModelIdsLive {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString && [.string("gpt-live-1"), .string("gpt-live-1.1"), .string("gpt-live-1.2")].contains(json) { return .choice(try OpenAI.ModelIdsLive.Choice.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.ModelIdsLive.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ModelIdsLive {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gptLiveminusOne
        case gptLiveminusOne1
        case gptLiveminusOne2
        case other(String)
    }
}
