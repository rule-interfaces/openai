public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoReadCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaVideoReadCall.TypeValue
        public var id: String
        public var callId: String
        public var status: OpenAI.BetaVideoReadCall.Status
        public var agent: OpenAI.BetaAgentTag?
        public var execution: OpenAI.BetaVideoReadCall.Execution?
        public var fileId: String?
        public var videoId: String?
        public var startSeconds: Double?
        public var endSeconds: Double?
        public var compression: Double?
        public var modalities: [OpenAI.BetaVideoReadCall.Modalities]?
        public var frames: OpenAI.BetaVideoFrameOptions?

        public init(
            id: String,
            callId: String,
            status: OpenAI.BetaVideoReadCall.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            execution: OpenAI.BetaVideoReadCall.Execution? = nil,
            fileId: String? = nil,
            videoId: String? = nil,
            startSeconds: Double? = nil,
            endSeconds: Double? = nil,
            compression: Double? = nil,
            modalities: [OpenAI.BetaVideoReadCall.Modalities]? = nil,
            frames: OpenAI.BetaVideoFrameOptions? = nil
        ) {
            self.id = id
            self.callId = callId
            self.status = status
            self.agent = agent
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
            type: OpenAI.BetaVideoReadCall.TypeValue,
            id: String,
            callId: String,
            status: OpenAI.BetaVideoReadCall.Status,
            agent: OpenAI.BetaAgentTag?,
            execution: OpenAI.BetaVideoReadCall.Execution?,
            fileId: String?,
            videoId: String?,
            startSeconds: Double?,
            endSeconds: Double?,
            compression: Double?,
            modalities: [OpenAI.BetaVideoReadCall.Modalities]?,
            frames: OpenAI.BetaVideoFrameOptions?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.status = status
            self.agent = agent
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

extension OpenAI.BetaVideoReadCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaVideoReadCall.Status {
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

extension OpenAI.BetaVideoReadCall.Execution {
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

extension OpenAI.BetaVideoReadCall.Modalities {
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

extension OpenAI.BetaVideoReadCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoReadCall = "video_read_call"
    }
}

extension OpenAI.BetaVideoReadCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.BetaVideoReadCall {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}

extension OpenAI.BetaVideoReadCall {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case frames
        case audio
        case other(String)
    }
}
