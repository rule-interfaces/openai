public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoMetadataCallItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var id: String
        public var execution: OpenAI.BetaVideoMetadataCallItemParam.Execution
        public var agent: OpenAI.BetaAgentTagParam?
        public var videoId: String?
        public var fileId: String?

        public init(
            callId: String,
            type: String,
            id: String,
            execution: OpenAI.BetaVideoMetadataCallItemParam.Execution,
            agent: OpenAI.BetaAgentTagParam? = nil,
            videoId: String? = nil,
            fileId: String? = nil
        ) {
            self.callId = callId
            self.type = type
            self.id = id
            self.execution = execution
            self.agent = agent
            self.videoId = videoId
            self.fileId = fileId
        }
    }
}

extension OpenAI.BetaVideoMetadataCallItemParam {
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
