public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoCharacterResource: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var id: String?
        public var name: String?

        public init(createdAt: Int64, id: String? = nil, name: String? = nil) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoReferenceInputParam: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var model: OpenAI.VideoModel
        public var status: OpenAI.VideoResource.Status
        public var progress: Int64
        public var createdAt: Int64
        public var size: OpenAI.VideoResource.Size
        public var seconds: String
        public var completedAt: Int64?
        public var expiresAt: Int64?
        public var prompt: String?
        public var remixedFromVideoId: String?
        public var error: OpenAI.VideoError?

        public init(
            id: String,
            object: String,
            model: OpenAI.VideoModel,
            status: OpenAI.VideoResource.Status,
            progress: Int64,
            createdAt: Int64,
            size: OpenAI.VideoResource.Size,
            seconds: String,
            completedAt: Int64? = nil,
            expiresAt: Int64? = nil,
            prompt: String? = nil,
            remixedFromVideoId: String? = nil,
            error: OpenAI.VideoError? = nil
        ) {
            self.id = id
            self.object = object
            self.model = model
            self.status = status
            self.progress = progress
            self.createdAt = createdAt
            self.size = size
            self.seconds = seconds
            self.completedAt = completedAt
            self.expiresAt = expiresAt
            self.prompt = prompt
            self.remixedFromVideoId = remixedFromVideoId
            self.error = error
        }
    }
}

extension OpenAI.VideoResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case queued
        case inProgress
        case completed
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "queued": .queued
                case "in_progress": .inProgress
                case "completed": .completed
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .queued: "queued"
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.VideoResource {
    public enum Size: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case _720X1280
        case _1280X720
        case _1024X1792
        case _1792X1024
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "720x1280": ._720X1280
                case "1280x720": ._1280X720
                case "1024x1792": ._1024X1792
                case "1792x1024": ._1792X1024
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case ._720X1280: "720x1280"
            case ._1280X720: "1280x720"
            case ._1024X1792: "1024x1792"
            case ._1792X1024: "1792x1024"
            case .other(let value): value
            }
        }
    }
}
