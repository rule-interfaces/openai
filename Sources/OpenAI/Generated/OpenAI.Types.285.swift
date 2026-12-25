public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeTranscriptionSessionCreateResponseGA: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var object: String
        public var expiresAt: Int64?
        public var include: [String]?
        public var audio: OpenAI.RealtimeTranscriptionSessionCreateResponseGA.Audio?

        public init(type: String, id: String, object: String, expiresAt: Int64? = nil, include: [String]? = nil, audio: OpenAI.RealtimeTranscriptionSessionCreateResponseGA.Audio? = nil) {
            self.type = type
            self.id = id
            self.object = object
            self.expiresAt = expiresAt
            self.include = include
            self.audio = audio
        }
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateResponseGA.Audio.Input.NoiseReduction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case nearField
        case farField
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "near_field": .nearField
                case "far_field": .farField
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .nearField: "near_field"
            case .farField: "far_field"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateResponseGA.Audio.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoiseReduction: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.RealtimeTranscriptionSessionCreateResponseGA.Audio.Input.NoiseReduction.TypeValue?
        public var strength: Double?

        public init(type: OpenAI.RealtimeTranscriptionSessionCreateResponseGA.Audio.Input.NoiseReduction.TypeValue? = nil, strength: Double? = nil) {
            self.type = type
            self.strength = strength
        }
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateResponseGA.Audio.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurnDetection: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var threshold: Double?
        public var prefixPaddingMs: Int64?
        public var silenceDurationMs: Int64?

        public init(type: String? = nil, threshold: Double? = nil, prefixPaddingMs: Int64? = nil, silenceDurationMs: Int64? = nil) {
            self.type = type
            self.threshold = threshold
            self.prefixPaddingMs = prefixPaddingMs
            self.silenceDurationMs = silenceDurationMs
        }
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateResponseGA.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.RealtimeAudioFormats?
        public var transcription: OpenAI.AudioTranscriptionResponse?
        public var noiseReduction: OpenAI.RealtimeTranscriptionSessionCreateResponseGA.Audio.Input.NoiseReduction?
        public var turnDetection: OpenAI.RealtimeTranscriptionSessionCreateResponseGA.Audio.Input.TurnDetection?

        public init(
            format: OpenAI.RealtimeAudioFormats? = nil,
            transcription: OpenAI.AudioTranscriptionResponse? = nil,
            noiseReduction: OpenAI.RealtimeTranscriptionSessionCreateResponseGA.Audio.Input.NoiseReduction? = nil,
            turnDetection: OpenAI.RealtimeTranscriptionSessionCreateResponseGA.Audio.Input.TurnDetection? = nil
        ) {
            self.format = format
            self.transcription = transcription
            self.noiseReduction = noiseReduction
            self.turnDetection = turnDetection
        }
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateResponseGA {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var input: OpenAI.RealtimeTranscriptionSessionCreateResponseGA.Audio.Input?

        public init(input: OpenAI.RealtimeTranscriptionSessionCreateResponseGA.Audio.Input? = nil) {
            self.input = input
        }
    }
}
