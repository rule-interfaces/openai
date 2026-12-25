public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMessagesResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.MessageObject]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(object: String, data: [OpenAI.MessageObject], firstId: String, lastId: String, hasMore: Bool) {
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
    public struct MessageContentImageFileObject: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageFile: OpenAI.MessageContentImageFileObject.ImageFile

        public init(type: String, imageFile: OpenAI.MessageContentImageFileObject.ImageFile) {
            self.type = type
            self.imageFile = imageFile
        }
    }
}

extension OpenAI.MessageContentImageFileObject.ImageFile {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case low
        case high
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "low": .low
                case "high": .high
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .low: "low"
            case .high: "high"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.MessageContentImageFileObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageFile: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var detail: OpenAI.MessageContentImageFileObject.ImageFile.Detail?

        public init(fileId: String, detail: OpenAI.MessageContentImageFileObject.ImageFile.Detail? = nil) {
            self.fileId = fileId
            self.detail = detail
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentImageUrlObject: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: OpenAI.MessageContentImageUrlObject.ImageUrl

        public init(type: String, imageUrl: OpenAI.MessageContentImageUrlObject.ImageUrl) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension OpenAI.MessageContentImageUrlObject.ImageUrl {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case low
        case high
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "low": .low
                case "high": .high
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .low: "low"
            case .high: "high"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.MessageContentImageUrlObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var detail: OpenAI.MessageContentImageUrlObject.ImageUrl.Detail?

        public init(url: String, detail: OpenAI.MessageContentImageUrlObject.ImageUrl.Detail? = nil) {
            self.url = url
            self.detail = detail
        }
    }
}
