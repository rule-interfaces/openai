public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTranslationResponseVerboseJson: Hashable, Sendable, JSON.Coded {
        public var language: String
        public var duration: Double
        public var text: String
        public var segments: [OpenAI.TranscriptionSegment]?

        public init(language: String, duration: Double, text: String, segments: [OpenAI.TranscriptionSegment]? = nil) {
            self.language = language
            self.duration = duration
            self.text = text
            self.segments = segments
        }
    }
}
