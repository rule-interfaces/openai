public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioTranscription: Hashable, Sendable, JSON.Coded {
        public var model: OpenAI.AudioTranscription.Model?
        public var language: String?
        public var languages: [String]?
        public var keywords: [String]?
        public var prompt: String?
        public var delay: OpenAI.AudioTranscription.Delay?

        public init(
            model: OpenAI.AudioTranscription.Model? = nil,
            language: String? = nil,
            languages: [String]? = nil,
            keywords: [String]? = nil,
            prompt: String? = nil,
            delay: OpenAI.AudioTranscription.Delay? = nil
        ) {
            self.model = model
            self.language = language
            self.languages = languages
            self.keywords = keywords
            self.prompt = prompt
            self.delay = delay
        }
    }
}

extension OpenAI.AudioTranscription.Model.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "whisper-1": .whisperminusOne
            case "gpt-transcribe": .gptTranscribe
            case "gpt-live-transcribe": .gptLiveTranscribe
            case "gpt-4o-mini-transcribe": .gpt4OMiniTranscribe
            case "gpt-4o-mini-transcribe-2025-12-15": .gpt4OMiniTranscribe2025MinusOne2minusOne5
            case "gpt-4o-transcribe": .gpt4OTranscribe
            case "gpt-4o-transcribe-diarize": .gpt4OTranscribeDiarize
            case "gpt-realtime-whisper": .gptRealtimeWhisper
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .whisperminusOne: "whisper-1"
        case .gptTranscribe: "gpt-transcribe"
        case .gptLiveTranscribe: "gpt-live-transcribe"
        case .gpt4OMiniTranscribe: "gpt-4o-mini-transcribe"
        case .gpt4OMiniTranscribe2025MinusOne2minusOne5: "gpt-4o-mini-transcribe-2025-12-15"
        case .gpt4OTranscribe: "gpt-4o-transcribe"
        case .gpt4OTranscribeDiarize: "gpt-4o-transcribe-diarize"
        case .gptRealtimeWhisper: "gpt-realtime-whisper"
        case .other(let value): value
        }
    }
}

extension OpenAI.AudioTranscription.Model {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("whisper-1"),
                        .string("gpt-transcribe"),
                        .string("gpt-live-transcribe"),
                        .string("gpt-4o-mini-transcribe"),
                        .string("gpt-4o-mini-transcribe-2025-12-15"),
                        .string("gpt-4o-transcribe"),
                        .string("gpt-4o-transcribe-diarize"),
                        .string("gpt-realtime-whisper"),
                    ].contains(json)
                {
                    return .choice(try OpenAI.AudioTranscription.Model.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.AudioTranscription.Model.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.AudioTranscription.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case whisperminusOne
        case gptTranscribe
        case gptLiveTranscribe
        case gpt4OMiniTranscribe
        case gpt4OMiniTranscribe2025MinusOne2minusOne5
        case gpt4OTranscribe
        case gpt4OTranscribeDiarize
        case gptRealtimeWhisper
        case other(String)
    }
}

extension OpenAI.AudioTranscription.Delay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "minimal": .minimal
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .minimal: "minimal"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .other(let value): value
        }
    }
}

extension OpenAI.AudioTranscription {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.AudioTranscription.Model.Choice)
        case other(JSON)
    }
}

extension OpenAI.AudioTranscription {
    public enum Delay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minimal
        case low
        case medium
        case high
        case xhigh
        case other(String)
    }
}
