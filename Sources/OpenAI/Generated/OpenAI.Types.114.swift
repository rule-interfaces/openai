public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceFunction: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String

        public init(type: String, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceMCP: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var serverLabel: String
        public var name: String?

        public init(type: String, serverLabel: String, name: String? = nil) {
            self.type = type
            self.serverLabel = serverLabel
            self.name = name
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeReasoning: Hashable, Sendable, JSON.Coded {
        public var effort: OpenAI.RealtimeReasoning.Effort?

        public init(effort: OpenAI.RealtimeReasoning.Effort? = nil) {
            self.effort = effort
        }
    }
}

extension OpenAI.RealtimeReasoning {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case minimal
        case low
        case medium
        case high
        case xhigh
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "minimal": .minimal
                case "low": .low
                case "medium": .medium
                case "high": .high
                case "xhigh": .xhigh
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .minimal: "minimal"
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .xhigh: "xhigh"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    public enum RealtimeTruncation: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenAI.RealtimeTruncation.Choice)
        indirect case object(OpenAI.RealtimeTruncation.Object)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("retention_ratio") { return .object(try OpenAI.RealtimeTruncation.Object.coder.parse(json: json)) }
                    if json.isString && [.string("auto"), .string("disabled")].contains(json) { return .choice(try OpenAI.RealtimeTruncation.Choice.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try OpenAI.RealtimeTruncation.Choice.coder.json(value)
                    case .object(let value): try OpenAI.RealtimeTruncation.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.RealtimeTruncation.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenLimits: Hashable, Sendable, JSON.Coded {
        public var postInstructions: Int64?

        public init(postInstructions: Int64? = nil) {
            self.postInstructions = postInstructions
        }
    }
}

extension OpenAI.RealtimeTruncation {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.RealtimeTruncation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var retentionRatio: Double
        public var tokenLimits: OpenAI.RealtimeTruncation.Object.TokenLimits?

        public init(type: String, retentionRatio: Double, tokenLimits: OpenAI.RealtimeTruncation.Object.TokenLimits? = nil) {
            self.type = type
            self.retentionRatio = retentionRatio
            self.tokenLimits = tokenLimits
        }
    }
}
