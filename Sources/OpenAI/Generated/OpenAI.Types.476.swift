public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoReadCallItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var id: String
        public var status: String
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
            type: String,
            id: String,
            status: String,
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

extension OpenAI.BetaVideoReadCallItemParam {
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

extension OpenAI.BetaVideoReadCallItemParam {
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
