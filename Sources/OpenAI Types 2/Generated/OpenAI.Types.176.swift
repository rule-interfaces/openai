public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptionDiarizedSegment: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.TranscriptionDiarizedSegment.TypeValue
        public var id: String
        public var start: Double
        public var end: Double
        public var text: String
        public var speaker: String

        public init(id: String, start: Double, end: Double, text: String, speaker: String) {
            self.id = id
            self.start = start
            self.end = end
            self.text = text
            self.speaker = speaker
            self.type = .transcriptTextSegment
        }

        private init(type: OpenAI.TranscriptionDiarizedSegment.TypeValue, id: String, start: Double, end: Double, text: String, speaker: String) {
            self.type = type
            self.id = id
            self.start = start
            self.end = end
            self.text = text
            self.speaker = speaker
        }
    }
}

extension OpenAI.TranscriptionDiarizedSegment.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.TranscriptionDiarizedSegment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transcriptTextSegment = "transcript.text.segment"
    }
}
