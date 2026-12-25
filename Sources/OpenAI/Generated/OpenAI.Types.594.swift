public import JSON

extension OpenAI {
    public enum InputAudioFormat: Hashable, Sendable, JSON.Coded {
        indirect case encodedAudioFormatParam(OpenAI.EncodedAudioFormatParam)
        indirect case rawAudioFormatParam(OpenAI.RawAudioFormatParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("audio/pcm") { return .rawAudioFormatParam(try OpenAI.RawAudioFormatParam.coder.parse(json: json)) }
                    if json.isObject && OpenAI.has(json, ["type"]) { return .encodedAudioFormatParam(try OpenAI.EncodedAudioFormatParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .encodedAudioFormatParam(let value): try OpenAI.EncodedAudioFormatParam.coder.json(value)
                    case .rawAudioFormatParam(let value): try OpenAI.RawAudioFormatParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
