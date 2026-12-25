public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRunsResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.RunObject]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(object: String, data: [OpenAI.RunObject], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMessageRequest: Hashable, Sendable, JSON.Coded {
        public var role: OpenAI.CreateMessageRequest.Role
        public var content: OpenAI.CreateMessageRequest.Content
        public var attachments: [OpenAI.CreateMessageRequest.Attachments]?
        public var metadata: [String: String]?

        public init(
            role: OpenAI.CreateMessageRequest.Role,
            content: OpenAI.CreateMessageRequest.Content,
            attachments: [OpenAI.CreateMessageRequest.Attachments]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.role = role
            self.content = content
            self.attachments = attachments
            self.metadata = metadata
        }
    }
}

extension OpenAI.CreateMessageRequest.Content {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case messageContentImageFileObject(OpenAI.MessageContentImageFileObject)
        indirect case messageContentImageUrlObject(OpenAI.MessageContentImageUrlObject)
        indirect case messageRequestContentTextObject(OpenAI.MessageRequestContentTextObject)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("image_file") { return .messageContentImageFileObject(try OpenAI.MessageContentImageFileObject.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("image_url") { return .messageContentImageUrlObject(try OpenAI.MessageContentImageUrlObject.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("text") { return .messageRequestContentTextObject(try OpenAI.MessageRequestContentTextObject.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .messageContentImageFileObject(let value): try OpenAI.MessageContentImageFileObject.coder.json(value)
                    case .messageContentImageUrlObject(let value): try OpenAI.MessageContentImageUrlObject.coder.json(value)
                    case .messageRequestContentTextObject(let value): try OpenAI.MessageRequestContentTextObject.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.CreateMessageRequest.Attachments {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case assistantToolsCode(OpenAI.AssistantToolsCode)
        indirect case assistantToolsFileSearchTypeOnly(OpenAI.AssistantToolsFileSearchTypeOnly)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("code_interpreter") { return .assistantToolsCode(try OpenAI.AssistantToolsCode.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("file_search") { return .assistantToolsFileSearchTypeOnly(try OpenAI.AssistantToolsFileSearchTypeOnly.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .assistantToolsCode(let value): try OpenAI.AssistantToolsCode.coder.json(value)
                    case .assistantToolsFileSearchTypeOnly(let value): try OpenAI.AssistantToolsFileSearchTypeOnly.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.CreateMessageRequest {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case user
        case assistant
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "user": .user
                case "assistant": .assistant
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .user: "user"
            case .assistant: "assistant"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.CreateMessageRequest {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.CreateMessageRequest.Content.List])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.CreateMessageRequest.Content.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.CreateMessageRequest.Content.List.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.CreateMessageRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachments: Hashable, Sendable, JSON.Coded {
        public var fileId: String?
        public var tools: [OpenAI.CreateMessageRequest.Attachments.Tools]?

        public init(fileId: String? = nil, tools: [OpenAI.CreateMessageRequest.Attachments.Tools]? = nil) {
            self.fileId = fileId
            self.tools = tools
        }
    }
}
