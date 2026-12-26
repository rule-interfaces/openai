public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    public enum RealtimeTruncation: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenAI.RealtimeTruncation.Choice)
        indirect case retentionRatioTruncation(OpenAI.RealtimeTruncation.RetentionRatioTruncation)
        case other(JSON)
    }
}

extension OpenAI.RealtimeTruncation.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension OpenAI.RealtimeTruncation.RetentionRatioTruncation.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RealtimeTruncation.RetentionRatioTruncation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionRatio = "retention_ratio"
    }
}

extension OpenAI.RealtimeTruncation.RetentionRatioTruncation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenLimits: Hashable, Sendable, JSON.Coded {
        public var postInstructions: Int64?

        public init(postInstructions: Int64? = nil) {
            self.postInstructions = postInstructions
        }
    }
}

extension OpenAI.RealtimeTruncation {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("retention_ratio") { return .retentionRatioTruncation(try OpenAI.RealtimeTruncation.RetentionRatioTruncation.coder.parse(json: json)) }
                if json.isString && [.string("auto"), .string("disabled")].contains(json) { return .choice(try OpenAI.RealtimeTruncation.Choice.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenAI.RealtimeTruncation.Choice.coder.json(value)
                case .retentionRatioTruncation(let value): try OpenAI.RealtimeTruncation.RetentionRatioTruncation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RealtimeTruncation {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case disabled
        case other(String)
    }
}

extension OpenAI.RealtimeTruncation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionRatioTruncation: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RealtimeTruncation.RetentionRatioTruncation.TypeValue
        public var retentionRatio: Double
        public var tokenLimits: OpenAI.RealtimeTruncation.RetentionRatioTruncation.TokenLimits?

        public init(retentionRatio: Double, tokenLimits: OpenAI.RealtimeTruncation.RetentionRatioTruncation.TokenLimits? = nil) {
            self.retentionRatio = retentionRatio
            self.tokenLimits = tokenLimits
            self.type = .retentionRatio
        }

        private init(type: OpenAI.RealtimeTruncation.RetentionRatioTruncation.TypeValue, retentionRatio: Double, tokenLimits: OpenAI.RealtimeTruncation.RetentionRatioTruncation.TokenLimits?) {
            self.type = type
            self.retentionRatio = retentionRatio
            self.tokenLimits = tokenLimits
        }
    }
}
