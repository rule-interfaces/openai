public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoReadCallItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.BetaVideoReadCallItemParam.TypeValue
        public var id: String
        public let status: OpenAI.BetaVideoReadCallItemParam.Status
        public var execution: OpenAI.BetaVideoReadCallItemParam.Execution
        public var startSeconds: Double
        public var endSeconds: Double
        public var modalities: [OpenAI.BetaVideoReadCallItemParam.Modalities]
        public var agent: OpenAI.BetaAgentTagParam?
        public var videoId: String?
        public var fileId: String?
        public var compression: Double?
        public var frames: OpenAI.BetaVideoFrameOptionsParam?

        public init(
            callId: String,
            id: String,
            execution: OpenAI.BetaVideoReadCallItemParam.Execution,
            startSeconds: Double,
            endSeconds: Double,
            modalities: [OpenAI.BetaVideoReadCallItemParam.Modalities],
            agent: OpenAI.BetaAgentTagParam? = nil,
            videoId: String? = nil,
            fileId: String? = nil,
            compression: Double? = nil,
            frames: OpenAI.BetaVideoFrameOptionsParam? = nil
        ) {
            self.callId = callId
            self.id = id
            self.execution = execution
            self.startSeconds = startSeconds
            self.endSeconds = endSeconds
            self.modalities = modalities
            self.agent = agent
            self.videoId = videoId
            self.fileId = fileId
            self.compression = compression
            self.frames = frames
            self.type = .videoReadCall
            self.status = .completed
        }

        private init(
            callId: String,
            type: OpenAI.BetaVideoReadCallItemParam.TypeValue,
            id: String,
            status: OpenAI.BetaVideoReadCallItemParam.Status,
            execution: OpenAI.BetaVideoReadCallItemParam.Execution,
            startSeconds: Double,
            endSeconds: Double,
            modalities: [OpenAI.BetaVideoReadCallItemParam.Modalities],
            agent: OpenAI.BetaAgentTagParam?,
            videoId: String?,
            fileId: String?,
            compression: Double?,
            frames: OpenAI.BetaVideoFrameOptionsParam?
        ) {
            self.callId = callId
            self.type = type
            self.id = id
            self.status = status
            self.execution = execution
            self.startSeconds = startSeconds
            self.endSeconds = endSeconds
            self.modalities = modalities
            self.agent = agent
            self.videoId = videoId
            self.fileId = fileId
            self.compression = compression
            self.frames = frames
        }
    }
}

extension OpenAI.BetaVideoReadCallItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaVideoReadCallItemParam.Status {
    public var description: String { rawValue }
}

extension OpenAI.BetaVideoReadCallItemParam.Execution {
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

extension OpenAI.BetaVideoReadCallItemParam.Modalities {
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

extension OpenAI.BetaVideoReadCallItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoReadCall = "video_read_call"
    }
}

extension OpenAI.BetaVideoReadCallItemParam {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case completed
    }
}

extension OpenAI.BetaVideoReadCallItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}

extension OpenAI.BetaVideoReadCallItemParam {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case frames
        case audio
        case other(String)
    }
}
