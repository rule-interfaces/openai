public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCustomToolParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var async: Bool?
        public var description: String?
        public var format: OpenAI.BetaCustomToolParam.Format?
        public var deferLoading: Bool?
        public var allowedCallers: [OpenAI.BetaCustomToolParam.AllowedCallers]?

        public init(
            type: String,
            name: String,
            async: Bool? = nil,
            description: String? = nil,
            format: OpenAI.BetaCustomToolParam.Format? = nil,
            deferLoading: Bool? = nil,
            allowedCallers: [OpenAI.BetaCustomToolParam.AllowedCallers]? = nil
        ) {
            self.type = type
            self.name = name
            self.async = async
            self.description = description
            self.format = format
            self.deferLoading = deferLoading
            self.allowedCallers = allowedCallers
        }
    }
}

extension OpenAI.BetaCustomToolParam {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case betaCustomTextFormatParam(OpenAI.BetaCustomTextFormatParam)
        indirect case betaCustomGrammarFormatParam(OpenAI.BetaCustomGrammarFormatParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("grammar") { return .betaCustomGrammarFormatParam(try OpenAI.BetaCustomGrammarFormatParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("text") { return .betaCustomTextFormatParam(try OpenAI.BetaCustomTextFormatParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaCustomTextFormatParam(let value): try OpenAI.BetaCustomTextFormatParam.coder.json(value)
                    case .betaCustomGrammarFormatParam(let value): try OpenAI.BetaCustomGrammarFormatParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.BetaCustomToolParam {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case direct
        case programmatic
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "direct": .direct
                case "programmatic": .programmatic
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .direct: "direct"
            case .programmatic: "programmatic"
            case .other(let value): value
            }
        }
    }
}
