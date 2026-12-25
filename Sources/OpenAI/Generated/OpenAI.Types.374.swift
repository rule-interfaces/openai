public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMetadataCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var execution: OpenAI.VideoMetadataCall.Execution
        public var fileId: String?
        public var videoId: String?

        public init(type: String, id: String, callId: String, execution: OpenAI.VideoMetadataCall.Execution, fileId: String? = nil, videoId: String? = nil) {
            self.type = type
            self.id = id
            self.callId = callId
            self.execution = execution
            self.fileId = fileId
            self.videoId = videoId
        }
    }
}

extension OpenAI.VideoMetadataCall {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case client
        case server
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "client": .client
                case "server": .server
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .client: "client"
            case .server: "server"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoReadCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var status: OpenAI.VideoReadCall.Status
        public var execution: OpenAI.VideoReadCall.Execution?
        public var fileId: String?
        public var videoId: String?
        public var startSeconds: Double?
        public var endSeconds: Double?
        public var compression: Double?
        public var modalities: [OpenAI.VideoReadCall.Modalities]?
        public var frames: OpenAI.VideoFrameOptions?

        public init(
            type: String,
            id: String,
            callId: String,
            status: OpenAI.VideoReadCall.Status,
            execution: OpenAI.VideoReadCall.Execution? = nil,
            fileId: String? = nil,
            videoId: String? = nil,
            startSeconds: Double? = nil,
            endSeconds: Double? = nil,
            compression: Double? = nil,
            modalities: [OpenAI.VideoReadCall.Modalities]? = nil,
            frames: OpenAI.VideoFrameOptions? = nil
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.status = status
            self.execution = execution
            self.fileId = fileId
            self.videoId = videoId
            self.startSeconds = startSeconds
            self.endSeconds = endSeconds
            self.compression = compression
            self.modalities = modalities
            self.frames = frames
        }
    }
}

extension OpenAI.VideoReadCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case incomplete
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "incomplete": .incomplete
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .incomplete: "incomplete"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.VideoReadCall {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case client
        case server
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "client": .client
                case "server": .server
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .client: "client"
            case .server: "server"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.VideoReadCall {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case frames
        case audio
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "frames": .frames
                case "audio": .audio
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .frames: "frames"
            case .audio: "audio"
            case .other(let value): value
            }
        }
    }
}
