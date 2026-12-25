import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCacheWriteTokensDetails: Hashable, Sendable, JSON.Coded {
        @Named("ttl_30m_tokens")
        public var ttl30MTokens: Int64
        @Named("ttl_12h_tokens")
        public var ttl12HTokens: Int64

        public init(ttl30MTokens: Int64, ttl12HTokens: Int64) {
            self.ttl30MTokens = ttl30MTokens
            self.ttl12HTokens = ttl12HTokens
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponsesAudioUserMessage: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: [OpenAI.ResponsesUserInputContent]
        public var type: String?

        public init(role: String, content: [OpenAI.ResponsesUserInputContent], type: String? = nil) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}

extension OpenAI {
    public enum VideoInputItemParam: Hashable, Sendable, JSON.Coded {
        indirect case videoMetadataCallItemParam(OpenAI.VideoMetadataCallItemParam)
        indirect case videoReadCallItemParam(OpenAI.VideoReadCallItemParam)
        indirect case videoMetadataCallOutputItemParam(OpenAI.VideoMetadataCallOutputItemParam)
        indirect case videoReadCallOutputItemParam(OpenAI.VideoReadCallOutputItemParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("video_read_call") && json["status"] == .string("completed") {
                        return .videoReadCallItemParam(try OpenAI.VideoReadCallItemParam.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("video_read_call_output") && json["status"] == .string("completed") {
                        return .videoReadCallOutputItemParam(try OpenAI.VideoReadCallOutputItemParam.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("video_metadata_call") { return .videoMetadataCallItemParam(try OpenAI.VideoMetadataCallItemParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("video_metadata_call_output") {
                        return .videoMetadataCallOutputItemParam(try OpenAI.VideoMetadataCallOutputItemParam.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .videoMetadataCallItemParam(let value): try OpenAI.VideoMetadataCallItemParam.coder.json(value)
                    case .videoReadCallItemParam(let value): try OpenAI.VideoReadCallItemParam.coder.json(value)
                    case .videoMetadataCallOutputItemParam(let value): try OpenAI.VideoMetadataCallOutputItemParam.coder.json(value)
                    case .videoReadCallOutputItemParam(let value): try OpenAI.VideoReadCallOutputItemParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
