public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoReadCallItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.VideoReadCallItemParam.TypeValue
        public var id: String
        public let status: OpenAI.VideoReadCallItemParam.Status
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
            id: String,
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
            self.id = id
            self.execution = execution
            self.startSeconds = startSeconds
            self.endSeconds = endSeconds
            self.modalities = modalities
            self.videoId = videoId
            self.fileId = fileId
            self.compression = compression
            self.frames = frames
            self.type = .videoReadCall
            self.status = .completed
        }

        private init(
            callId: String,
            type: OpenAI.VideoReadCallItemParam.TypeValue,
            id: String,
            status: OpenAI.VideoReadCallItemParam.Status,
            execution: OpenAI.VideoReadCallItemParam.Execution,
            startSeconds: Double,
            endSeconds: Double,
            modalities: [OpenAI.VideoReadCallItemParam.Modalities],
            videoId: String?,
            fileId: String?,
            compression: Double?,
            frames: OpenAI.VideoFrameOptionsParam?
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

extension OpenAI.VideoReadCallItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VideoReadCallItemParam.Status {
    public var description: String { rawValue }
}

extension OpenAI.VideoReadCallItemParam.Execution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client": .client
            case "server": .server
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "client"
        case .server: "server"
        case .other(let value): value
        }
    }
}

extension OpenAI.VideoReadCallItemParam.Modalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "frames": .frames
            case "audio": .audio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .frames: "frames"
        case .audio: "audio"
        case .other(let value): value
        }
    }
}

extension OpenAI.VideoReadCallItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoReadCall = "video_read_call"
    }
}

extension OpenAI.VideoReadCallItemParam {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case completed
    }
}

extension OpenAI.VideoReadCallItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}

extension OpenAI.VideoReadCallItemParam {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case frames
        case audio
        case other(String)
    }
}
