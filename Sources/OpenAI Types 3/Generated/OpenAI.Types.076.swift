public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCustomToolParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCustomToolParam.TypeValue
        public var name: String
        public var async: Bool?
        public var description: String?
        public var format: OpenAI.BetaCustomToolParam.Format?
        public var deferLoading: Bool?
        public var allowedCallers: [OpenAI.BetaCustomToolParam.AllowedCallers]?

        public init(
            name: String,
            async: Bool? = nil,
            description: String? = nil,
            format: OpenAI.BetaCustomToolParam.Format? = nil,
            deferLoading: Bool? = nil,
            allowedCallers: [OpenAI.BetaCustomToolParam.AllowedCallers]? = nil
        ) {
            self.name = name
            self.async = async
            self.description = description
            self.format = format
            self.deferLoading = deferLoading
            self.allowedCallers = allowedCallers
            self.type = .custom
        }

        private init(
            type: OpenAI.BetaCustomToolParam.TypeValue,
            name: String,
            async: Bool?,
            description: String?,
            format: OpenAI.BetaCustomToolParam.Format?,
            deferLoading: Bool?,
            allowedCallers: [OpenAI.BetaCustomToolParam.AllowedCallers]?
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

extension OpenAI.BetaCustomToolParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCustomToolParam.Format {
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

extension OpenAI.BetaCustomToolParam.AllowedCallers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "programmatic": .programmatic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .programmatic: "programmatic"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaCustomToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension OpenAI.BetaCustomToolParam {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case betaCustomTextFormatParam(OpenAI.BetaCustomTextFormatParam)
        indirect case betaCustomGrammarFormatParam(OpenAI.BetaCustomGrammarFormatParam)
        case other(JSON)
    }
}

extension OpenAI.BetaCustomToolParam {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}
