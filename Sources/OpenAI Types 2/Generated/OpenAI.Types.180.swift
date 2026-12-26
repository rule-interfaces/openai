public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptTextDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.TranscriptTextDeltaEvent.TypeValue
        public var delta: String
        public var logprobs: [OpenAI.TranscriptTextDeltaEvent.Logprobs]?
        public var segmentId: String?

        public init(delta: String, logprobs: [OpenAI.TranscriptTextDeltaEvent.Logprobs]? = nil, segmentId: String? = nil) {
            self.delta = delta
            self.logprobs = logprobs
            self.segmentId = segmentId
            self.type = .transcriptTextDelta
        }

        private init(type: OpenAI.TranscriptTextDeltaEvent.TypeValue, delta: String, logprobs: [OpenAI.TranscriptTextDeltaEvent.Logprobs]?, segmentId: String?) {
            self.type = type
            self.delta = delta
            self.logprobs = logprobs
            self.segmentId = segmentId
        }
    }
}

extension OpenAI.TranscriptTextDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.TranscriptTextDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transcriptTextDelta = "transcript.text.delta"
    }
}

extension OpenAI.TranscriptTextDeltaEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logprobs: Hashable, Sendable, JSON.Coded {
        public var token: String?
        public var logprob: Double?
        public var bytes: [Int64]?

        public init(token: String? = nil, logprob: Double? = nil, bytes: [Int64]? = nil) {
            self.token = token
            self.logprob = logprob
            self.bytes = bytes
        }
    }
}
