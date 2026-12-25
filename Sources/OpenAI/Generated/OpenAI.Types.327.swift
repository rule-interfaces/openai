public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponsesAudioUserMessage: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: [OpenAI.BetaResponsesUserInputContent]
        public var type: String?

        public init(role: String, content: [OpenAI.BetaResponsesUserInputContent], type: String? = nil) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}

extension OpenAI {
    public enum BetaVideoInputItemParam: Hashable, Sendable, JSON.Coded {
        indirect case betaVideoMetadataCallItemParam(OpenAI.BetaVideoMetadataCallItemParam)
        indirect case betaVideoReadCallItemParam(OpenAI.BetaVideoReadCallItemParam)
        indirect case betaVideoMetadataCallOutputItemParam(OpenAI.BetaVideoMetadataCallOutputItemParam)
        indirect case betaVideoReadCallOutputItemParam(OpenAI.BetaVideoReadCallOutputItemParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("video_read_call") && json["status"] == .string("completed") {
                        return .betaVideoReadCallItemParam(try OpenAI.BetaVideoReadCallItemParam.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("video_read_call_output") && json["status"] == .string("completed") {
                        return .betaVideoReadCallOutputItemParam(try OpenAI.BetaVideoReadCallOutputItemParam.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("video_metadata_call") { return .betaVideoMetadataCallItemParam(try OpenAI.BetaVideoMetadataCallItemParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("video_metadata_call_output") {
                        return .betaVideoMetadataCallOutputItemParam(try OpenAI.BetaVideoMetadataCallOutputItemParam.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaVideoMetadataCallItemParam(let value): try OpenAI.BetaVideoMetadataCallItemParam.coder.json(value)
                    case .betaVideoReadCallItemParam(let value): try OpenAI.BetaVideoReadCallItemParam.coder.json(value)
                    case .betaVideoMetadataCallOutputItemParam(let value): try OpenAI.BetaVideoMetadataCallOutputItemParam.coder.json(value)
                    case .betaVideoReadCallOutputItemParam(let value): try OpenAI.BetaVideoReadCallOutputItemParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
