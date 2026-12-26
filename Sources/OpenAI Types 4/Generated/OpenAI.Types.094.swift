public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptTextDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.TranscriptTextDoneEvent.TypeValue
        public var text: String
        public var languages: [OpenAI.TranscriptionLanguage]?
        public var logprobs: [OpenAI.TranscriptTextDoneEvent.Logprobs]?
        public var usage: OpenAI.TranscriptTextUsageTokens?

        public init(text: String, languages: [OpenAI.TranscriptionLanguage]? = nil, logprobs: [OpenAI.TranscriptTextDoneEvent.Logprobs]? = nil, usage: OpenAI.TranscriptTextUsageTokens? = nil) {
            self.text = text
            self.languages = languages
            self.logprobs = logprobs
            self.usage = usage
            self.type = .transcriptTextDone
        }

        private init(
            type: OpenAI.TranscriptTextDoneEvent.TypeValue,
            text: String,
            languages: [OpenAI.TranscriptionLanguage]?,
            logprobs: [OpenAI.TranscriptTextDoneEvent.Logprobs]?,
            usage: OpenAI.TranscriptTextUsageTokens?
        ) {
            self.type = type
            self.text = text
            self.languages = languages
            self.logprobs = logprobs
            self.usage = usage
        }
    }
}

extension OpenAI.TranscriptTextDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.TranscriptTextDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transcriptTextDone = "transcript.text.done"
    }
}

extension OpenAI.TranscriptTextDoneEvent {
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
