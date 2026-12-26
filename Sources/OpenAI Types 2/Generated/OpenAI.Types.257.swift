public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMetadataCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.VideoMetadataCall.TypeValue
        public var id: String
        public var callId: String
        public var execution: OpenAI.VideoMetadataCall.Execution
        public var fileId: String?
        public var videoId: String?

        public init(id: String, callId: String, execution: OpenAI.VideoMetadataCall.Execution, fileId: String? = nil, videoId: String? = nil) {
            self.id = id
            self.callId = callId
            self.execution = execution
            self.fileId = fileId
            self.videoId = videoId
            self.type = .videoMetadataCall
        }

        private init(type: OpenAI.VideoMetadataCall.TypeValue, id: String, callId: String, execution: OpenAI.VideoMetadataCall.Execution, fileId: String?, videoId: String?) {
            self.type = type
            self.id = id
            self.callId = callId
            self.execution = execution
            self.fileId = fileId
            self.videoId = videoId
        }
    }
}

extension OpenAI.VideoMetadataCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VideoMetadataCall.Execution {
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

extension OpenAI.VideoMetadataCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoMetadataCall = "video_metadata_call"
    }
}

extension OpenAI.VideoMetadataCall {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}
