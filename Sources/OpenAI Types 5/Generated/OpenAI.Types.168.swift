public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum VideoReferenceParam: Hashable, Sendable, JSON.Coded {
        indirect case clientVideoReferenceParam(OpenAI.ClientVideoReferenceParam)
        indirect case hostedVideoReferenceParam(OpenAI.HostedVideoReferenceParam)
        case other(JSON)
    }
}

extension OpenAI.VideoReferenceParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_video_reference") && json["execution"] == .string("client") {
                    return .clientVideoReferenceParam(try OpenAI.ClientVideoReferenceParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("input_video_reference") && json["execution"] == .string("server") {
                    return .hostedVideoReferenceParam(try OpenAI.HostedVideoReferenceParam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .clientVideoReferenceParam(let value): try OpenAI.ClientVideoReferenceParam.coder.json(value)
                case .hostedVideoReferenceParam(let value): try OpenAI.HostedVideoReferenceParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
