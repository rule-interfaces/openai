public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum CreateTranscriptionResponseStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case transcriptTextSegmentEvent(OpenAI.TranscriptTextSegmentEvent)
        indirect case transcriptTextDeltaEvent(OpenAI.TranscriptTextDeltaEvent)
        indirect case transcriptTextDoneEvent(OpenAI.TranscriptTextDoneEvent)
        case other(JSON)
    }
}

extension OpenAI.CreateTranscriptionResponseStreamEvent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("transcript.text.segment") { return .transcriptTextSegmentEvent(try OpenAI.TranscriptTextSegmentEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("transcript.text.delta") { return .transcriptTextDeltaEvent(try OpenAI.TranscriptTextDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("transcript.text.done") { return .transcriptTextDoneEvent(try OpenAI.TranscriptTextDoneEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .transcriptTextSegmentEvent(let value): try OpenAI.TranscriptTextSegmentEvent.coder.json(value)
                case .transcriptTextDeltaEvent(let value): try OpenAI.TranscriptTextDeltaEvent.coder.json(value)
                case .transcriptTextDoneEvent(let value): try OpenAI.TranscriptTextDoneEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
