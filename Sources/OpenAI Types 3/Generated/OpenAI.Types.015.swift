public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum CreateSpeechResponseStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case speechAudioDeltaEvent(OpenAI.SpeechAudioDeltaEvent)
        indirect case speechAudioDoneEvent(OpenAI.SpeechAudioDoneEvent)
        case other(JSON)
    }
}

extension OpenAI.CreateSpeechResponseStreamEvent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("speech.audio.delta") { return .speechAudioDeltaEvent(try OpenAI.SpeechAudioDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("speech.audio.done") { return .speechAudioDoneEvent(try OpenAI.SpeechAudioDoneEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .speechAudioDeltaEvent(let value): try OpenAI.SpeechAudioDeltaEvent.coder.json(value)
                case .speechAudioDoneEvent(let value): try OpenAI.SpeechAudioDoneEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
