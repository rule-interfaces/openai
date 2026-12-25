public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseTextParam: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.BetaTextResponseFormatConfiguration?
        public var verbosity: OpenAI.BetaResponseTextParam.Verbosity?

        public init(format: OpenAI.BetaTextResponseFormatConfiguration? = nil, verbosity: OpenAI.BetaResponseTextParam.Verbosity? = nil) {
            self.format = format
            self.verbosity = verbosity
        }
    }
}

extension OpenAI.BetaResponseTextParam {
    public enum Verbosity: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case medium
        case high
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "low": .low
                case "medium": .medium
                case "high": .high
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    public enum BetaPersonalityEnum: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.BetaPersonalityEnum.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString && [.string("friendly"), .string("pragmatic")].contains(json) { return .choice(try OpenAI.BetaPersonalityEnum.Choice.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.BetaPersonalityEnum.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.BetaPersonalityEnum {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case friendly
        case pragmatic
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "friendly": .friendly
                case "pragmatic": .pragmatic
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .friendly: "friendly"
            case .pragmatic: "pragmatic"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    public enum BetaConversationParam: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case betaConversationParam2(OpenAI.BetaConversationParam2)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && OpenAI.has(json, ["id"]) { return .betaConversationParam2(try OpenAI.BetaConversationParam2.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .betaConversationParam2(let value): try OpenAI.BetaConversationParam2.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
