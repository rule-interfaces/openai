public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaTokenCountsResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var inputTokens: Int64

        public init(object: String, inputTokens: Int64) {
            self.object = object
            self.inputTokens = inputTokens
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenCountAccessProgramsParam: Hashable, Sendable, JSON.Coded {
        public var cyber: OpenAI.TokenCountAccessProgramsParam.Cyber?

        public init(cyber: OpenAI.TokenCountAccessProgramsParam.Cyber? = nil) {
            self.cyber = cyber
        }
    }
}

extension OpenAI.TokenCountAccessProgramsParam {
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
    public enum InputItem: Hashable, Sendable, JSON.Coded {
        indirect case easyInputMessage(OpenAI.EasyInputMessage)
        indirect case item(OpenAI.Item)
        indirect case compactionTriggerItemParam(OpenAI.CompactionTriggerItemParam)
        indirect case itemReferenceParam(OpenAI.ItemReferenceParam)
        indirect case programItemParam(OpenAI.ProgramItemParam)
        indirect case programOutputItemParam(OpenAI.ProgramOutputItemParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("program") { return .programItemParam(try OpenAI.ProgramItemParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("program_output") { return .programOutputItemParam(try OpenAI.ProgramOutputItemParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("compaction_trigger") { return .compactionTriggerItemParam(try OpenAI.CompactionTriggerItemParam.coder.parse(json: json)) }
                    if json.isObject && OpenAI.has(json, ["role", "content"]) { return .easyInputMessage(try OpenAI.EasyInputMessage.coder.parse(json: json)) }
                    if json.isObject && OpenAI.has(json, ["id"]) { return .itemReferenceParam(try OpenAI.ItemReferenceParam.coder.parse(json: json)) }
                    if json.isObject { return .item(try OpenAI.Item.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .easyInputMessage(let value): try OpenAI.EasyInputMessage.coder.json(value)
                    case .item(let value): try OpenAI.Item.coder.json(value)
                    case .compactionTriggerItemParam(let value): try OpenAI.CompactionTriggerItemParam.coder.json(value)
                    case .itemReferenceParam(let value): try OpenAI.ItemReferenceParam.coder.json(value)
                    case .programItemParam(let value): try OpenAI.ProgramItemParam.coder.json(value)
                    case .programOutputItemParam(let value): try OpenAI.ProgramOutputItemParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
