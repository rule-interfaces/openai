public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum BetaVideoReferenceParam: Hashable, Sendable, JSON.Coded {
        indirect case betaClientVideoReferenceParam(OpenAI.BetaClientVideoReferenceParam)
        indirect case betaHostedVideoReferenceParam(OpenAI.BetaHostedVideoReferenceParam)
        case other(JSON)
    }
}

extension OpenAI.BetaVideoReferenceParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_video_reference") && json["execution"] == .string("client") {
                    return .betaClientVideoReferenceParam(try OpenAI.BetaClientVideoReferenceParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("input_video_reference") && json["execution"] == .string("server") {
                    return .betaHostedVideoReferenceParam(try OpenAI.BetaHostedVideoReferenceParam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaClientVideoReferenceParam(let value): try OpenAI.BetaClientVideoReferenceParam.coder.json(value)
                case .betaHostedVideoReferenceParam(let value): try OpenAI.BetaHostedVideoReferenceParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
