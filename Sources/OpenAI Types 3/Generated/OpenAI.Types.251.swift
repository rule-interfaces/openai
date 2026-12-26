public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaOutputTextContentParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaOutputTextContentParam.TypeValue
        public var text: String
        public var annotations: [OpenAI.BetaOutputTextContentParam.Annotations]?

        public init(text: String, annotations: [OpenAI.BetaOutputTextContentParam.Annotations]? = nil) {
            self.text = text
            self.annotations = annotations
            self.type = .outputText
        }

        private init(type: OpenAI.BetaOutputTextContentParam.TypeValue, text: String, annotations: [OpenAI.BetaOutputTextContentParam.Annotations]?) {
            self.type = type
            self.text = text
            self.annotations = annotations
        }
    }
}

extension OpenAI.BetaOutputTextContentParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaOutputTextContentParam.Annotations {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("container_file_citation") { return .betaContainerFileCitationParam(try OpenAI.BetaContainerFileCitationParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("url_citation") { return .betaUrlCitationParam(try OpenAI.BetaUrlCitationParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_citation") { return .betaFileCitationParam(try OpenAI.BetaFileCitationParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaFileCitationParam(let value): try OpenAI.BetaFileCitationParam.coder.json(value)
                case .betaUrlCitationParam(let value): try OpenAI.BetaUrlCitationParam.coder.json(value)
                case .betaContainerFileCitationParam(let value): try OpenAI.BetaContainerFileCitationParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaOutputTextContentParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outputText = "output_text"
    }
}

extension OpenAI.BetaOutputTextContentParam {
    public enum Annotations: Hashable, Sendable, JSON.Coded {
        indirect case betaFileCitationParam(OpenAI.BetaFileCitationParam)
        indirect case betaUrlCitationParam(OpenAI.BetaUrlCitationParam)
        indirect case betaContainerFileCitationParam(OpenAI.BetaContainerFileCitationParam)
        case other(JSON)
    }
}
