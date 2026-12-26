public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeTranslationSession: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.RealtimeTranslationSession.TypeValue
        public var expiresAt: Int64
        public var model: String
        public var audio: OpenAI.RealtimeTranslationSession.Audio

        public init(id: String, expiresAt: Int64, model: String, audio: OpenAI.RealtimeTranslationSession.Audio) {
            self.id = id
            self.expiresAt = expiresAt
            self.model = model
            self.audio = audio
            self.type = .translation
        }

        private init(id: String, type: OpenAI.RealtimeTranslationSession.TypeValue, expiresAt: Int64, model: String, audio: OpenAI.RealtimeTranslationSession.Audio) {
            self.id = id
            self.type = type
            self.expiresAt = expiresAt
            self.model = model
            self.audio = audio
        }
    }
}

extension OpenAI.RealtimeTranslationSession.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RealtimeTranslationSession.Audio.Input.NoiseReduction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "near_field": .nearField
            case "far_field": .farField
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nearField: "near_field"
        case .farField: "far_field"
        case .other(let value): value
        }
    }
}

extension OpenAI.RealtimeTranslationSession.Audio.Input.NoiseReduction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nearField
        case farField
        case other(String)
    }
}

extension OpenAI.RealtimeTranslationSession.Audio.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transcription: Hashable, Sendable, JSON.Coded {
        public var model: String

        public init(model: String) {
            self.model = model
        }
    }
}

extension OpenAI.RealtimeTranslationSession.Audio.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoiseReduction: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.RealtimeTranslationSession.Audio.Input.NoiseReduction.TypeValue
        public var strength: Double?

        public init(type: OpenAI.RealtimeTranslationSession.Audio.Input.NoiseReduction.TypeValue, strength: Double? = nil) {
            self.type = type
            self.strength = strength
        }
    }
}

extension OpenAI.RealtimeTranslationSession.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var transcription: OpenAI.RealtimeTranslationSession.Audio.Input.Transcription?
        public var noiseReduction: OpenAI.RealtimeTranslationSession.Audio.Input.NoiseReduction?

        public init(transcription: OpenAI.RealtimeTranslationSession.Audio.Input.Transcription? = nil, noiseReduction: OpenAI.RealtimeTranslationSession.Audio.Input.NoiseReduction? = nil) {
            self.transcription = transcription
            self.noiseReduction = noiseReduction
        }
    }
}

extension OpenAI.RealtimeTranslationSession.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        public var language: String?

        public init(language: String? = nil) {
            self.language = language
        }
    }
}

extension OpenAI.RealtimeTranslationSession {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case translation
    }
}

extension OpenAI.RealtimeTranslationSession {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var input: OpenAI.RealtimeTranslationSession.Audio.Input?
        public var output: OpenAI.RealtimeTranslationSession.Audio.Output?

        public init(input: OpenAI.RealtimeTranslationSession.Audio.Input? = nil, output: OpenAI.RealtimeTranslationSession.Audio.Output? = nil) {
            self.input = input
            self.output = output
        }
    }
}
