public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoMetadataCallItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.BetaVideoMetadataCallItemParam.TypeValue
        public var id: String
        public var execution: OpenAI.BetaVideoMetadataCallItemParam.Execution
        public var agent: OpenAI.BetaAgentTagParam?
        public var videoId: String?
        public var fileId: String?

        public init(callId: String, id: String, execution: OpenAI.BetaVideoMetadataCallItemParam.Execution, agent: OpenAI.BetaAgentTagParam? = nil, videoId: String? = nil, fileId: String? = nil) {
            self.callId = callId
            self.id = id
            self.execution = execution
            self.agent = agent
            self.videoId = videoId
            self.fileId = fileId
            self.type = .videoMetadataCall
        }

        private init(
            callId: String,
            type: OpenAI.BetaVideoMetadataCallItemParam.TypeValue,
            id: String,
            execution: OpenAI.BetaVideoMetadataCallItemParam.Execution,
            agent: OpenAI.BetaAgentTagParam?,
            videoId: String?,
            fileId: String?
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

extension OpenAI.BetaVideoMetadataCallItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaVideoMetadataCallItemParam.Execution {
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

extension OpenAI.BetaVideoMetadataCallItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoMetadataCall = "video_metadata_call"
    }
}

extension OpenAI.BetaVideoMetadataCallItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}
