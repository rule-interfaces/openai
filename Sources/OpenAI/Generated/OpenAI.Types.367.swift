public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoMetadataCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var callId: String
        public var execution: OpenAI.BetaVideoMetadataCall.Execution
        public var agent: OpenAI.BetaAgentTag?
        public var fileId: String?
        public var videoId: String?

        public init(type: String, id: String, callId: String, execution: OpenAI.BetaVideoMetadataCall.Execution, agent: OpenAI.BetaAgentTag? = nil, fileId: String? = nil, videoId: String? = nil) {
            self.type = type
            self.id = id
            self.callId = callId
            self.execution = execution
            self.agent = agent
            self.fileId = fileId
            self.videoId = videoId
        }
    }
}

extension OpenAI.BetaVideoMetadataCall {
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
