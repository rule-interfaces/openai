public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CustomToolParam.TypeValue
        public var name: String
        public var async: Bool?
        public var description: String?
        public var format: OpenAI.CustomToolParam.Format?
        public var deferLoading: Bool?
        public var allowedCallers: [OpenAI.CustomToolParam.AllowedCallers]?

        public init(
            name: String,
            async: Bool? = nil,
            description: String? = nil,
            format: OpenAI.CustomToolParam.Format? = nil,
            deferLoading: Bool? = nil,
            allowedCallers: [OpenAI.CustomToolParam.AllowedCallers]? = nil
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
            type: OpenAI.CustomToolParam.TypeValue,
            name: String,
            async: Bool?,
            description: String?,
            format: OpenAI.CustomToolParam.Format?,
            deferLoading: Bool?,
            allowedCallers: [OpenAI.CustomToolParam.AllowedCallers]?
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

extension OpenAI.CustomToolParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CustomToolParam.Format {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("grammar") { return .customGrammarFormatParam(try OpenAI.CustomGrammarFormatParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .customTextFormatParam(try OpenAI.CustomTextFormatParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customTextFormatParam(let value): try OpenAI.CustomTextFormatParam.coder.json(value)
                case .customGrammarFormatParam(let value): try OpenAI.CustomGrammarFormatParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.CustomToolParam.AllowedCallers {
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

extension OpenAI.CustomToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension OpenAI.CustomToolParam {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case customTextFormatParam(OpenAI.CustomTextFormatParam)
        indirect case customGrammarFormatParam(OpenAI.CustomGrammarFormatParam)
        case other(JSON)
    }
}

extension OpenAI.CustomToolParam {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}
