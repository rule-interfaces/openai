public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMetadataCallItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var id: String
        public var execution: OpenAI.VideoMetadataCallItemParam.Execution
        public var videoId: String?
        public var fileId: String?

        public init(callId: String, type: String, id: String, execution: OpenAI.VideoMetadataCallItemParam.Execution, videoId: String? = nil, fileId: String? = nil) {
            self.callId = callId
            self.type = type
            self.id = id
            self.execution = execution
            self.videoId = videoId
            self.fileId = fileId
        }
    }
}

extension OpenAI.VideoMetadataCallItemParam {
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
    public struct VideoReadCallItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var id: String
        public var status: String
        public var execution: OpenAI.VideoReadCallItemParam.Execution
        public var startSeconds: Double
        public var endSeconds: Double
        public var modalities: [OpenAI.VideoReadCallItemParam.Modalities]
        public var videoId: String?
        public var fileId: String?
        public var compression: Double?
        public var frames: OpenAI.VideoFrameOptionsParam?

        public init(
            callId: String,
            type: String,
            id: String,
            status: String,
            execution: OpenAI.VideoReadCallItemParam.Execution,
            startSeconds: Double,
            endSeconds: Double,
            modalities: [OpenAI.VideoReadCallItemParam.Modalities],
            videoId: String? = nil,
            fileId: String? = nil,
            compression: Double? = nil,
            frames: OpenAI.VideoFrameOptionsParam? = nil
        ) {
            self.callId = callId
            self.type = type
            self.id = id
            self.status = status
            self.execution = execution
            self.startSeconds = startSeconds
            self.endSeconds = endSeconds
            self.modalities = modalities
            self.videoId = videoId
            self.fileId = fileId
            self.compression = compression
            self.frames = frames
        }
    }
}

extension OpenAI.VideoReadCallItemParam {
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

extension OpenAI.VideoReadCallItemParam {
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
