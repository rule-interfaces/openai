public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.MessageObject.Object
        public var createdAt: Int64
        public var threadId: String
        public var status: OpenAI.MessageObject.Status
        public var role: OpenAI.MessageObject.Role
        public var content: [OpenAI.MessageObject.Content]
        public var incompleteDetails: OpenAI.MessageObject.IncompleteDetails?
        public var completedAt: Int64?
        public var incompleteAt: Int64?
        public var assistantId: String?
        public var runId: String?
        public var attachments: [OpenAI.MessageObject.Attachments]?
        public var metadata: [String: String]?

        public init(
            id: String,
            createdAt: Int64,
            threadId: String,
            status: OpenAI.MessageObject.Status,
            role: OpenAI.MessageObject.Role,
            content: [OpenAI.MessageObject.Content],
            incompleteDetails: OpenAI.MessageObject.IncompleteDetails? = nil,
            completedAt: Int64? = nil,
            incompleteAt: Int64? = nil,
            assistantId: String? = nil,
            runId: String? = nil,
            attachments: [OpenAI.MessageObject.Attachments]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.threadId = threadId
            self.status = status
            self.role = role
            self.content = content
            self.incompleteDetails = incompleteDetails
            self.completedAt = completedAt
            self.incompleteAt = incompleteAt
            self.assistantId = assistantId
            self.runId = runId
            self.attachments = attachments
            self.metadata = metadata
            self.object = .threadMessage
        }

        private init(
            id: String,
            object: OpenAI.MessageObject.Object,
            createdAt: Int64,
            threadId: String,
            status: OpenAI.MessageObject.Status,
            role: OpenAI.MessageObject.Role,
            content: [OpenAI.MessageObject.Content],
            incompleteDetails: OpenAI.MessageObject.IncompleteDetails?,
            completedAt: Int64?,
            incompleteAt: Int64?,
            assistantId: String?,
            runId: String?,
            attachments: [OpenAI.MessageObject.Attachments]?,
            metadata: [String: String]?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.threadId = threadId
            self.status = status
            self.role = role
            self.content = content
            self.incompleteDetails = incompleteDetails
            self.completedAt = completedAt
            self.incompleteAt = incompleteAt
            self.assistantId = assistantId
            self.runId = runId
            self.attachments = attachments
            self.metadata = metadata
        }
    }
}

extension OpenAI.MessageObject.Object {
    public var description: String { rawValue }
}

extension OpenAI.MessageObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "incomplete": .incomplete
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .incomplete: "incomplete"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension OpenAI.MessageObject.IncompleteDetails.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "content_filter": .contentFilter
            case "max_tokens": .maxTokens
            case "run_cancelled": .runCancelled
            case "run_expired": .runExpired
            case "run_failed": .runFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contentFilter: "content_filter"
        case .maxTokens: "max_tokens"
        case .runCancelled: "run_cancelled"
        case .runExpired: "run_expired"
        case .runFailed: "run_failed"
        case .other(let value): value
        }
    }
}

extension OpenAI.MessageObject.IncompleteDetails {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contentFilter
        case maxTokens
        case runCancelled
        case runExpired
        case runFailed
        case other(String)
    }
}

extension OpenAI.MessageObject.Role {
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

extension OpenAI.MessageObject.Content {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image_file") { return .messageContentImageFileObject(try OpenAI.MessageContentImageFileObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_url") { return .messageContentImageUrlObject(try OpenAI.MessageContentImageUrlObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .messageContentTextObject(try OpenAI.MessageContentTextObject.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("refusal") { return .messageContentRefusalObject(try OpenAI.MessageContentRefusalObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageContentImageFileObject(let value): try OpenAI.MessageContentImageFileObject.coder.json(value)
                case .messageContentImageUrlObject(let value): try OpenAI.MessageContentImageUrlObject.coder.json(value)
                case .messageContentTextObject(let value): try OpenAI.MessageContentTextObject.coder.json(value)
                case .messageContentRefusalObject(let value): try OpenAI.MessageContentRefusalObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.MessageObject.Attachments.Tools {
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

extension OpenAI.MessageObject.Attachments {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case assistantToolsCode(OpenAI.AssistantToolsCode)
        indirect case assistantToolsFileSearchTypeOnly(OpenAI.AssistantToolsFileSearchTypeOnly)
        case other(JSON)
    }
}

extension OpenAI.MessageObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadMessage = "thread.message"
    }
}

extension OpenAI.MessageObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case incomplete
        case completed
        case other(String)
    }
}

extension OpenAI.MessageObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncompleteDetails: Hashable, Sendable, JSON.Coded {
        public var reason: OpenAI.MessageObject.IncompleteDetails.Reason

        public init(reason: OpenAI.MessageObject.IncompleteDetails.Reason) {
            self.reason = reason
        }
    }
}

extension OpenAI.MessageObject {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case other(String)
    }
}

extension OpenAI.MessageObject {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case messageContentImageFileObject(OpenAI.MessageContentImageFileObject)
        indirect case messageContentImageUrlObject(OpenAI.MessageContentImageUrlObject)
        indirect case messageContentTextObject(OpenAI.MessageContentTextObject)
        indirect case messageContentRefusalObject(OpenAI.MessageContentRefusalObject)
        case other(JSON)
    }
}

extension OpenAI.MessageObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachments: Hashable, Sendable, JSON.Coded {
        public var fileId: String?
        public var tools: [OpenAI.MessageObject.Attachments.Tools]?

        public init(fileId: String? = nil, tools: [OpenAI.MessageObject.Attachments.Tools]? = nil) {
            self.fileId = fileId
            self.tools = tools
        }
    }
}
