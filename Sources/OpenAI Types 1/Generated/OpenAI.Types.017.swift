public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionMessageList: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ChatCompletionMessageList.Object
        public var data: [OpenAI.ChatCompletionMessageList.Data]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenAI.ChatCompletionMessageList.Data], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
            self.object = .list
        }

        private init(object: OpenAI.ChatCompletionMessageList.Object, data: [OpenAI.ChatCompletionMessageList.Data], hasMore: Bool, firstId: String?, lastId: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI.ChatCompletionMessageList.Object {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionMessageList.Data.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            case "tool": .tool
            case "system": .system
            case "function": .function
            case "developer": .developer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .tool: "tool"
        case .system: "system"
        case .function: "function"
        case .developer: "developer"
        case .other(let value): value
        }
    }
}

extension OpenAI.ChatCompletionMessageList.Data.ContentParts.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image_url": .imageUrl
            case "input_audio": .inputAudio
            case "file": .file
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .imageUrl: "image_url"
        case .inputAudio: "input_audio"
        case .file: "file"
        case .other(let value): value
        }
    }
}

extension OpenAI.ChatCompletionMessageList.Data.ContentParts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case imageUrl
        case inputAudio
        case file
        case other(String)
    }
}

extension OpenAI.ChatCompletionMessageList.Data.ContentParts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var detail: String?

        public init(url: String, detail: String? = nil) {
            self.url = url
            self.detail = detail
        }
    }
}

extension OpenAI.ChatCompletionMessageList.Data.ContentParts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudio: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var format: String

        public init(data: String, format: String) {
            self.data = data
            self.format = format
        }
    }
}

extension OpenAI.ChatCompletionMessageList.Data.ContentParts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var fileData: String?
        public var filename: String?
        public var fileId: String?

        public init(fileData: String? = nil, filename: String? = nil, fileId: String? = nil) {
            self.fileData = fileData
            self.filename = filename
            self.fileId = fileId
        }
    }
}

extension OpenAI.ChatCompletionMessageList.Data {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case tool
        case system
        case function
        case developer
        case other(String)
    }
}

extension OpenAI.ChatCompletionMessageList.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentParts: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.ChatCompletionMessageList.Data.ContentParts.TypeValue
        public var text: String?
        public var imageUrl: OpenAI.ChatCompletionMessageList.Data.ContentParts.ImageUrl?
        public var inputAudio: OpenAI.ChatCompletionMessageList.Data.ContentParts.InputAudio?
        public var file: OpenAI.ChatCompletionMessageList.Data.ContentParts.File?

        public init(
            type: OpenAI.ChatCompletionMessageList.Data.ContentParts.TypeValue,
            text: String? = nil,
            imageUrl: OpenAI.ChatCompletionMessageList.Data.ContentParts.ImageUrl? = nil,
            inputAudio: OpenAI.ChatCompletionMessageList.Data.ContentParts.InputAudio? = nil,
            file: OpenAI.ChatCompletionMessageList.Data.ContentParts.File? = nil
        ) {
            self.type = type
            self.text = text
            self.imageUrl = imageUrl
            self.inputAudio = inputAudio
            self.file = file
        }
    }
}

extension OpenAI.ChatCompletionMessageList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension OpenAI.ChatCompletionMessageList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var role: OpenAI.ChatCompletionMessageList.Data.Role
        public var content: String?
        public var contentParts: [OpenAI.ChatCompletionMessageList.Data.ContentParts]?
        public var name: String?

        public init(
            id: String,
            role: OpenAI.ChatCompletionMessageList.Data.Role,
            content: String? = nil,
            contentParts: [OpenAI.ChatCompletionMessageList.Data.ContentParts]? = nil,
            name: String? = nil
        ) {
            self.id = id
            self.role = role
            self.content = content
            self.contentParts = contentParts
            self.name = name
        }
    }
}
