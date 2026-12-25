public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionQuestionInputText: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionQuestionInputImage: Hashable, Sendable, JSON.Coded {
        public var imageUrl: String
        public var type: String
        public var detail: OpenAI.DecisionQuestionInputImage.Detail?

        public init(imageUrl: String, type: String, detail: OpenAI.DecisionQuestionInputImage.Detail? = nil) {
            self.imageUrl = imageUrl
            self.type = type
            self.detail = detail
        }
    }
}

extension OpenAI.DecisionQuestionInputImage {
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
    public struct DecisionInputJson: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: OpenAI.DecisionInputJson.Data

        public init(type: String, data: OpenAI.DecisionInputJson.Data) {
            self.type = type
            self.data = data
        }
    }
}

extension OpenAI.DecisionInputJson {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case object([String: JSON])
        indirect case list([[String: JSON]])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .object(try JSON.Dictionary(JSON.coder).parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(JSON.Dictionary(JSON.coder)).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try JSON.Dictionary(JSON.coder).json(value)
                    case .list(let value): try JSON.Array(JSON.Dictionary(JSON.coder)).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
