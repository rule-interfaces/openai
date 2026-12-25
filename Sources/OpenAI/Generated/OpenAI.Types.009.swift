public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseItemList: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.ItemResource]
        public var hasMore: Bool
        public var firstId: String
        public var lastId: String

        public init(object: String, data: [OpenAI.ItemResource], hasMore: Bool, firstId: String, lastId: String) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaTokenCountAccessProgramsParam: Hashable, Sendable, JSON.Coded {
        public var cyber: OpenAI.BetaTokenCountAccessProgramsParam.Cyber?

        public init(cyber: OpenAI.BetaTokenCountAccessProgramsParam.Cyber? = nil) {
            self.cyber = cyber
        }
    }
}

extension OpenAI.BetaTokenCountAccessProgramsParam {
    public enum Cyber: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case standard
        case daybreakBlue
        case daybreakRed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "standard": .standard
                case "daybreak_blue": .daybreakBlue
                case "daybreak_red": .daybreakRed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .standard: "standard"
            case .daybreakBlue: "daybreak_blue"
            case .daybreakRed: "daybreak_red"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    public enum BetaInputItem: Hashable, Sendable, JSON.Coded {
        indirect case betaEasyInputMessage(OpenAI.BetaEasyInputMessage)
        indirect case betaItem(OpenAI.BetaItem)
        indirect case betaCompactionTriggerItemParam(OpenAI.BetaCompactionTriggerItemParam)
        indirect case betaItemReferenceParam(OpenAI.BetaItemReferenceParam)
        indirect case betaProgramItemParam(OpenAI.BetaProgramItemParam)
        indirect case betaProgramOutputItemParam(OpenAI.BetaProgramOutputItemParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("program") { return .betaProgramItemParam(try OpenAI.BetaProgramItemParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("program_output") { return .betaProgramOutputItemParam(try OpenAI.BetaProgramOutputItemParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("compaction_trigger") { return .betaCompactionTriggerItemParam(try OpenAI.BetaCompactionTriggerItemParam.coder.parse(json: json)) }
                    if json.isObject && OpenAI.has(json, ["role", "content"]) { return .betaEasyInputMessage(try OpenAI.BetaEasyInputMessage.coder.parse(json: json)) }
                    if json.isObject && OpenAI.has(json, ["id"]) { return .betaItemReferenceParam(try OpenAI.BetaItemReferenceParam.coder.parse(json: json)) }
                    if json.isObject { return .betaItem(try OpenAI.BetaItem.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaEasyInputMessage(let value): try OpenAI.BetaEasyInputMessage.coder.json(value)
                    case .betaItem(let value): try OpenAI.BetaItem.coder.json(value)
                    case .betaCompactionTriggerItemParam(let value): try OpenAI.BetaCompactionTriggerItemParam.coder.json(value)
                    case .betaItemReferenceParam(let value): try OpenAI.BetaItemReferenceParam.coder.json(value)
                    case .betaProgramItemParam(let value): try OpenAI.BetaProgramItemParam.coder.json(value)
                    case .betaProgramOutputItemParam(let value): try OpenAI.BetaProgramOutputItemParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
