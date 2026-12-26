public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAIContracts3.Threads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func get(threadId: String, _ query: OpenAIContracts3.Threads.Messages.Request.GetThreadIdQueryQuery) async throws(OpenAI.Failure) -> OpenAI.ListMessagesResponse
            func create(threadId: String, _ request: OpenAIContracts3.Threads.Messages.Request.Create) async throws(OpenAI.Failure) -> OpenAI.MessageObject
            func get(threadId: String, messageId: String) async throws(OpenAI.Failure) -> OpenAI.MessageObject
            func update(threadId: String, messageId: String, _ request: OpenAIContracts3.Threads.Messages.Request.Update) async throws(OpenAI.Failure) -> OpenAI.MessageObject
            func delete(threadId: String, messageId: String) async throws(OpenAI.Failure) -> OpenAI.DeleteMessageResponse
        }
    }
}

extension OpenAIContracts3.Threads.Messages: HTTP.Interface {}

extension OpenAIContracts3.Threads.Messages.GetThreadIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/threads"
        \.threadId
        "messages"
        HTTP.Query.form(OpenAIContracts3.Threads.Messages.Request.GetThreadIdQueryQuery.self)
    }
}

extension OpenAIContracts3.Threads.Messages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/threads"
        \.threadId
        "messages"
        HTTP.Body.json(OpenAIContracts3.Threads.Messages.Request.Create.self)
    }
}

extension OpenAIContracts3.Threads.Messages.GetThreadIdMessageId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/threads"
        \.threadId
        "messages"
        \.messageId
    }
}

extension OpenAIContracts3.Threads.Messages.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/threads"
        \.threadId
        "messages"
        \.messageId
        HTTP.Body.json(OpenAIContracts3.Threads.Messages.Request.Update.self)
    }
}

extension OpenAIContracts3.Threads.Messages.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/threads"
        \.threadId
        "messages"
        \.messageId
    }
}

extension OpenAIContracts3.Threads.Messages {
    public enum Request {}
}

extension OpenAIContracts3.Threads.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetThreadIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts3.Threads.Messages.Request.GetThreadIdQueryQuery.Order?
        public var after: String?
        public var before: String?
        public var runId: String?

        public init(limit: Int64? = nil, order: OpenAIContracts3.Threads.Messages.Request.GetThreadIdQueryQuery.Order? = nil, after: String? = nil, before: String? = nil, runId: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
            self.runId = runId
        }
    }
}

extension OpenAIContracts3.Threads.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var role: OpenAIContracts3.Threads.Messages.Request.Create.Role
        public var content: OpenAIContracts3.Threads.Messages.Request.Create.Content
        public var attachments: [OpenAIContracts3.Threads.Messages.Request.Create.Attachments]?
        public var metadata: [String: String]?

        public init(
            role: OpenAIContracts3.Threads.Messages.Request.Create.Role,
            content: OpenAIContracts3.Threads.Messages.Request.Create.Content,
            attachments: [OpenAIContracts3.Threads.Messages.Request.Create.Attachments]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.role = role
            self.content = content
            self.attachments = attachments
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts3.Threads.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: String]?

        public init(metadata: [String: String]? = nil) {
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts3.Threads.Messages.Request.GetThreadIdQueryQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Threads.Messages.Request.GetThreadIdQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts3.Threads.Messages.Request.Create.Role {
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

extension OpenAIContracts3.Threads.Messages.Request.Create.Content.List {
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

extension OpenAIContracts3.Threads.Messages.Request.Create.Content {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAIContracts3.Threads.Messages.Request.Create.Content.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAIContracts3.Threads.Messages.Request.Create.Content.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Threads.Messages.Request.Create.Content {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case messageContentImageFileObject(OpenAI.MessageContentImageFileObject)
        indirect case messageContentImageUrlObject(OpenAI.MessageContentImageUrlObject)
        indirect case messageRequestContentTextObject(OpenAI.MessageRequestContentTextObject)
        case other(JSON)
    }
}

extension OpenAIContracts3.Threads.Messages.Request.Create.Attachments.Tools {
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

extension OpenAIContracts3.Threads.Messages.Request.Create.Attachments {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case assistantToolsCode(OpenAI.AssistantToolsCode)
        indirect case assistantToolsFileSearchTypeOnly(OpenAI.AssistantToolsFileSearchTypeOnly)
        case other(JSON)
    }
}

extension OpenAIContracts3.Threads.Messages.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case other(String)
    }
}

extension OpenAIContracts3.Threads.Messages.Request.Create {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAIContracts3.Threads.Messages.Request.Create.Content.List])
        case other(JSON)
    }
}

extension OpenAIContracts3.Threads.Messages.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachments: Hashable, Sendable, JSON.Coded {
        public var fileId: String?
        public var tools: [OpenAIContracts3.Threads.Messages.Request.Create.Attachments.Tools]?

        public init(fileId: String? = nil, tools: [OpenAIContracts3.Threads.Messages.Request.Create.Attachments.Tools]? = nil) {
            self.fileId = fileId
            self.tools = tools
        }
    }
}
