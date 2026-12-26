public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageDeltaObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.MessageDeltaObject.Object
        public var delta: OpenAI.MessageDeltaObject.Delta

        public init(id: String, delta: OpenAI.MessageDeltaObject.Delta) {
            self.id = id
            self.delta = delta
            self.object = .threadMessageDelta
        }

        private init(id: String, object: OpenAI.MessageDeltaObject.Object, delta: OpenAI.MessageDeltaObject.Delta) {
            self.id = id
            self.object = object
            self.delta = delta
        }
    }
}

extension OpenAI.MessageDeltaObject.Object {
    public var description: String { rawValue }
}

extension OpenAI.MessageDeltaObject.Delta.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .other(let value): value
        }
    }
}

extension OpenAI.MessageDeltaObject.Delta.Content {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image_file") { return .messageDeltaContentImageFileObject(try OpenAI.MessageDeltaContentImageFileObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .messageDeltaContentTextObject(try OpenAI.MessageDeltaContentTextObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("refusal") { return .messageDeltaContentRefusalObject(try OpenAI.MessageDeltaContentRefusalObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_url") { return .messageDeltaContentImageUrlObject(try OpenAI.MessageDeltaContentImageUrlObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageDeltaContentImageFileObject(let value): try OpenAI.MessageDeltaContentImageFileObject.coder.json(value)
                case .messageDeltaContentTextObject(let value): try OpenAI.MessageDeltaContentTextObject.coder.json(value)
                case .messageDeltaContentRefusalObject(let value): try OpenAI.MessageDeltaContentRefusalObject.coder.json(value)
                case .messageDeltaContentImageUrlObject(let value): try OpenAI.MessageDeltaContentImageUrlObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.MessageDeltaObject.Delta {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case other(String)
    }
}

extension OpenAI.MessageDeltaObject.Delta {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case messageDeltaContentImageFileObject(OpenAI.MessageDeltaContentImageFileObject)
        indirect case messageDeltaContentTextObject(OpenAI.MessageDeltaContentTextObject)
        indirect case messageDeltaContentRefusalObject(OpenAI.MessageDeltaContentRefusalObject)
        indirect case messageDeltaContentImageUrlObject(OpenAI.MessageDeltaContentImageUrlObject)
        case other(JSON)
    }
}

extension OpenAI.MessageDeltaObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadMessageDelta = "thread.message.delta"
    }
}

extension OpenAI.MessageDeltaObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delta: Hashable, Sendable, JSON.Coded {
        public var role: OpenAI.MessageDeltaObject.Delta.Role?
        public var content: [OpenAI.MessageDeltaObject.Delta.Content]?

        public init(role: OpenAI.MessageDeltaObject.Delta.Role? = nil, content: [OpenAI.MessageDeltaObject.Delta.Content]? = nil) {
            self.role = role
            self.content = content
        }
    }
}
