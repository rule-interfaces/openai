public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentTextObject: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: OpenAI.MessageContentTextObject.Text

        public init(type: String, text: OpenAI.MessageContentTextObject.Text) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.MessageContentTextObject.Text {
    public enum Annotations: Hashable, Sendable, JSON.Coded {
        indirect case messageContentTextAnnotationsFileCitationObject(OpenAI.MessageContentTextAnnotationsFileCitationObject)
        indirect case messageContentTextAnnotationsFilePathObject(OpenAI.MessageContentTextAnnotationsFilePathObject)
        case other(JSON)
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentRefusalObject: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var refusal: String

        public init(type: String, refusal: String) {
            self.type = type
            self.refusal = refusal
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticChunkingStrategyResponseParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var `static`: OpenAI.StaticChunkingStrategy

        public init(type: String, static: OpenAI.StaticChunkingStrategy) {
            self.type = type
            self.`static` = `static`
        }
    }
}
