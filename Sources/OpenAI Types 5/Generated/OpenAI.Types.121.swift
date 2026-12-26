public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI {
    public enum VideoInputItemParam: Hashable, Sendable, JSON.Coded {
        indirect case videoMetadataCallItemParam(OpenAI.VideoMetadataCallItemParam)
        indirect case videoReadCallItemParam(OpenAI.VideoReadCallItemParam)
        indirect case videoMetadataCallOutputItemParam(OpenAI.VideoMetadataCallOutputItemParam)
        indirect case videoReadCallOutputItemParam(OpenAI.VideoReadCallOutputItemParam)
        case other(JSON)
    }
}

extension OpenAI.VideoInputItemParam {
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
