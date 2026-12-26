public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoReadCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.VideoReadCall.TypeValue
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
            self.type = .videoReadCall
        }

        private init(
            type: OpenAI.VideoReadCall.TypeValue,
            id: String,
            callId: String,
            status: OpenAI.VideoReadCall.Status,
            execution: OpenAI.VideoReadCall.Execution?,
            fileId: String?,
            videoId: String?,
            startSeconds: Double?,
            endSeconds: Double?,
            compression: Double?,
            modalities: [OpenAI.VideoReadCall.Modalities]?,
            frames: OpenAI.VideoFrameOptions?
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

extension OpenAI.VideoReadCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VideoReadCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.VideoReadCall.Execution {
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

extension OpenAI.VideoReadCall.Modalities {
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

extension OpenAI.VideoReadCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoReadCall = "video_read_call"
    }
}

extension OpenAI.VideoReadCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.VideoReadCall {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}

extension OpenAI.VideoReadCall {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case frames
        case audio
        case other(String)
    }
}
