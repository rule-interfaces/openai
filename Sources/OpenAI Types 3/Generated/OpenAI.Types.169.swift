public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentTextObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MessageContentTextObject.TypeValue
        public var text: OpenAI.MessageContentTextObject.Text

        public init(text: OpenAI.MessageContentTextObject.Text) {
            self.text = text
            self.type = .text
        }

        private init(type: OpenAI.MessageContentTextObject.TypeValue, text: OpenAI.MessageContentTextObject.Text) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.MessageContentTextObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageContentTextObject.Text.Annotations {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file_citation") {
                    return .messageContentTextAnnotationsFileCitationObject(try OpenAI.MessageContentTextAnnotationsFileCitationObject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("file_path") {
                    return .messageContentTextAnnotationsFilePathObject(try OpenAI.MessageContentTextAnnotationsFilePathObject.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageContentTextAnnotationsFileCitationObject(let value): try OpenAI.MessageContentTextAnnotationsFileCitationObject.coder.json(value)
                case .messageContentTextAnnotationsFilePathObject(let value): try OpenAI.MessageContentTextAnnotationsFilePathObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.MessageContentTextObject.Text {
    public enum Annotations: Hashable, Sendable, JSON.Coded {
        indirect case messageContentTextAnnotationsFileCitationObject(OpenAI.MessageContentTextAnnotationsFileCitationObject)
        indirect case messageContentTextAnnotationsFilePathObject(OpenAI.MessageContentTextAnnotationsFilePathObject)
        case other(JSON)
    }
}

extension OpenAI.MessageContentTextObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension OpenAI.MessageContentTextObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var annotations: [OpenAI.MessageContentTextObject.Text.Annotations]

        public init(value: String, annotations: [OpenAI.MessageContentTextObject.Text.Annotations]) {
            self.value = value
            self.annotations = annotations
        }
    }
}
