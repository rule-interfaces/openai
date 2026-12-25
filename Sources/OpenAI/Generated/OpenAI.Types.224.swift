public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptionDiarizedSegment: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var start: Double
        public var end: Double
        public var text: String
        public var speaker: String

        public init(type: String, id: String, start: Double, end: Double, text: String, speaker: String) {
            self.type = type
            self.id = id
            self.start = start
            self.end = end
            self.text = text
            self.speaker = speaker
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptionWord: Hashable, Sendable, JSON.Coded {
        public var word: String
        public var start: Double
        public var end: Double

        public init(word: String, start: Double, end: Double) {
            self.word = word
            self.start = start
            self.end = end
        }
    }
}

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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchError: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?
        public var param: String?
        public var line: Int64?

        public init(code: String? = nil, message: String? = nil, param: String? = nil, line: Int64? = nil) {
            self.code = code
            self.message = message
            self.param = param
            self.line = line
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchRequestCounts: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var completed: Int64
        public var failed: Int64

        public init(total: Int64, completed: Int64, failed: Int64) {
            self.total = total
            self.completed = completed
            self.failed = failed
        }
    }
}
