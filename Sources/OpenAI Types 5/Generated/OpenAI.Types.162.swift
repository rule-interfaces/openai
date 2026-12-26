public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseOutputText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseOutputText.TypeValue
        public var text: String
        public var annotations: [OpenAI.ResponseOutputText.Annotations]

        public init(text: String, annotations: [OpenAI.ResponseOutputText.Annotations]) {
            self.text = text
            self.annotations = annotations
            self.type = .outputText
        }

        private init(type: OpenAI.ResponseOutputText.TypeValue, text: String, annotations: [OpenAI.ResponseOutputText.Annotations]) {
            self.type = type
            self.text = text
            self.annotations = annotations
        }
    }
}

extension OpenAI.ResponseOutputText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseOutputText.Annotations {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file") { return .fileAnnotation(try OpenAI.FileAnnotation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("url") { return .urlAnnotation(try OpenAI.UrlAnnotation.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .fileAnnotation(let value): try OpenAI.FileAnnotation.coder.json(value)
                case .urlAnnotation(let value): try OpenAI.UrlAnnotation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ResponseOutputText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outputText = "output_text"
    }
}

extension OpenAI.ResponseOutputText {
    public enum Annotations: Hashable, Sendable, JSON.Coded {
        indirect case fileAnnotation(OpenAI.FileAnnotation)
        indirect case urlAnnotation(OpenAI.UrlAnnotation)
        case other(JSON)
    }
}
