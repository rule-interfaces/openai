public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionInputImageParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: String
        public var detail: OpenAI.LiveDecisionInputImageParam.Detail?

        public init(type: String, imageUrl: String, detail: OpenAI.LiveDecisionInputImageParam.Detail? = nil) {
            self.type = type
            self.imageUrl = imageUrl
            self.detail = detail
        }
    }
}

extension OpenAI.LiveDecisionInputImageParam {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case high
        case auto
        case original
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "low": .low
                case "high": .high
                case "auto": .auto
                case "original": .original
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .high: "high"
            case .auto: "auto"
            case .original: "original"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionInputJsonParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: OpenAI.LiveDecisionInputJsonParam.Data

        public init(type: String, data: OpenAI.LiveDecisionInputJsonParam.Data) {
            self.type = type
            self.data = data
        }
    }
}

extension OpenAI.LiveDecisionInputJsonParam {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case liveDecisionJsonObject(JSON)
        indirect case list([JSON])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .liveDecisionJsonObject(try JSON.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .liveDecisionJsonObject(let value): try JSON.coder.json(value)
                    case .list(let value): try JSON.Array(JSON.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
