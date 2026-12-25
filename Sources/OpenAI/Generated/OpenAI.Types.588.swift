public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionChoiceParam: Hashable, Sendable, JSON.Coded {
        public var value: OpenAI.LiveDecisionChoiceParam.Value
        public var description: String?

        public init(value: OpenAI.LiveDecisionChoiceParam.Value, description: String? = nil) {
            self.value = value
            self.description = description
        }
    }
}

extension OpenAI.LiveDecisionChoiceParam {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .flag(let value): try Bool.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionScoreLevelParam: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var description: String?

        public init(label: String, description: String? = nil) {
            self.label = label
            self.description = description
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileAnnotationSource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var filename: String

        public init(type: String, filename: String) {
            self.type = type
            self.filename = filename
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlAnnotationSource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var url: String

        public init(type: String, url: String) {
            self.type = type
            self.url = url
        }
    }
}
