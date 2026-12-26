public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptionSegment: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var seek: Int64
        public var start: Double
        public var end: Double
        public var text: String
        public var tokens: [Int64]
        public var temperature: Double
        public var avgLogprob: Double
        public var compressionRatio: Double
        public var noSpeechProb: Double

        public init(id: Int64, seek: Int64, start: Double, end: Double, text: String, tokens: [Int64], temperature: Double, avgLogprob: Double, compressionRatio: Double, noSpeechProb: Double) {
            self.id = id
            self.seek = seek
            self.start = start
            self.end = end
            self.text = text
            self.tokens = tokens
            self.temperature = temperature
            self.avgLogprob = avgLogprob
            self.compressionRatio = compressionRatio
            self.noSpeechProb = noSpeechProb
        }
    }
}
