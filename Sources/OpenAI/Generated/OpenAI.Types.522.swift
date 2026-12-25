public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsFileSearchResultObject: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var fileName: String
        public var score: Double
        public var content: [OpenAI.RunStepDetailsToolCallsFileSearchResultObject.Content]?

        public init(fileId: String, fileName: String, score: Double, content: [OpenAI.RunStepDetailsToolCallsFileSearchResultObject.Content]? = nil) {
            self.fileId = fileId
            self.fileName = fileName
            self.score = score
            self.content = content
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsFileSearchResultObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var text: String?

        public init(type: String? = nil, text: String? = nil) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMessageInputText: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMessageQuotedText: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachment: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.Attachment.TypeValue
        public var id: String
        public var name: String
        public var mimeType: String
        public var previewUrl: String?

        public init(type: OpenAI.Attachment.TypeValue, id: String, name: String, mimeType: String, previewUrl: String? = nil) {
            self.type = type
            self.id = id
            self.name = name
            self.mimeType = mimeType
            self.previewUrl = previewUrl
        }
    }
}

extension OpenAI.Attachment {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case image
        case file
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "image": .image
                case "file": .file
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .image: "image"
            case .file: "file"
            case .other(let value): value
            }
        }
    }
}
