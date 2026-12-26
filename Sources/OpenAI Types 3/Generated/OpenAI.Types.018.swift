public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTranscriptionResponseVerboseJson: Hashable, Sendable, JSON.Coded {
        public var language: String
        public var duration: Double
        public var text: String
        public var words: [OpenAI.TranscriptionWord]?
        public var segments: [OpenAI.TranscriptionSegment]?
        public var usage: OpenAI.TranscriptTextUsageDuration?

        public init(
            language: String,
            duration: Double,
            text: String,
            words: [OpenAI.TranscriptionWord]? = nil,
            segments: [OpenAI.TranscriptionSegment]? = nil,
            usage: OpenAI.TranscriptTextUsageDuration? = nil
        ) {
            self.language = language
            self.duration = duration
            self.text = text
            self.words = words
            self.segments = segments
            self.usage = usage
        }
    }
}
