public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum BetaInputAudioFormat: Hashable, Sendable, JSON.Coded {
        indirect case betaEncodedAudioFormatParam(OpenAI.BetaEncodedAudioFormatParam)
        indirect case betaRawAudioFormatParam(OpenAI.BetaRawAudioFormatParam)
        case other(JSON)
    }
}

extension OpenAI.BetaInputAudioFormat {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("audio/pcm") { return .betaRawAudioFormatParam(try OpenAI.BetaRawAudioFormatParam.coder.parse(json: json)) }
                if json.isObject && OpenAI.has(json, ["type"]) { return .betaEncodedAudioFormatParam(try OpenAI.BetaEncodedAudioFormatParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaEncodedAudioFormatParam(let value): try OpenAI.BetaEncodedAudioFormatParam.coder.json(value)
                case .betaRawAudioFormatParam(let value): try OpenAI.BetaRawAudioFormatParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
