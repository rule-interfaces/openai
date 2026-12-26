public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageDeltaContentTextObject: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public let type: OpenAI.MessageDeltaContentTextObject.TypeValue
        public var text: OpenAI.MessageDeltaContentTextObject.Text?

        public init(index: Int64, text: OpenAI.MessageDeltaContentTextObject.Text? = nil) {
            self.index = index
            self.text = text
            self.type = .text
        }

        private init(index: Int64, type: OpenAI.MessageDeltaContentTextObject.TypeValue, text: OpenAI.MessageDeltaContentTextObject.Text?) {
            self.index = index
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.MessageDeltaContentTextObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageDeltaContentTextObject.Text.Annotations {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file_citation") {
                    return .messageDeltaContentTextAnnotationsFileCitationObject(try OpenAI.MessageDeltaContentTextAnnotationsFileCitationObject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("file_path") {
                    return .messageDeltaContentTextAnnotationsFilePathObject(try OpenAI.MessageDeltaContentTextAnnotationsFilePathObject.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageDeltaContentTextAnnotationsFileCitationObject(let value): try OpenAI.MessageDeltaContentTextAnnotationsFileCitationObject.coder.json(value)
                case .messageDeltaContentTextAnnotationsFilePathObject(let value): try OpenAI.MessageDeltaContentTextAnnotationsFilePathObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.MessageDeltaContentTextObject.Text {
    public enum Annotations: Hashable, Sendable, JSON.Coded {
        indirect case messageDeltaContentTextAnnotationsFileCitationObject(OpenAI.MessageDeltaContentTextAnnotationsFileCitationObject)
        indirect case messageDeltaContentTextAnnotationsFilePathObject(OpenAI.MessageDeltaContentTextAnnotationsFilePathObject)
        case other(JSON)
    }
}

extension OpenAI.MessageDeltaContentTextObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension OpenAI.MessageDeltaContentTextObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var annotations: [OpenAI.MessageDeltaContentTextObject.Text.Annotations]?

        public init(value: String? = nil, annotations: [OpenAI.MessageDeltaContentTextObject.Text.Annotations]? = nil) {
            self.value = value
            self.annotations = annotations
        }
    }
}
