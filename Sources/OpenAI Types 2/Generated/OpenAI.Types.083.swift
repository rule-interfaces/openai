public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeTranslationSessionCreateRequest: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var audio: OpenAI.RealtimeTranslationSessionCreateRequest.Audio?

        public init(model: String, audio: OpenAI.RealtimeTranslationSessionCreateRequest.Audio? = nil) {
            self.model = model
            self.audio = audio
        }
    }
}

extension OpenAI.RealtimeTranslationSessionCreateRequest.Audio.Input.NoiseReduction.TypeValue {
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

extension OpenAI.RealtimeTranslationSessionCreateRequest.Audio.Input.NoiseReduction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nearField
        case farField
        case other(String)
    }
}

extension OpenAI.RealtimeTranslationSessionCreateRequest.Audio.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transcription: Hashable, Sendable, JSON.Coded {
        public var model: String

        public init(model: String) {
            self.model = model
        }
    }
}

extension OpenAI.RealtimeTranslationSessionCreateRequest.Audio.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoiseReduction: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.RealtimeTranslationSessionCreateRequest.Audio.Input.NoiseReduction.TypeValue
        public var strength: Double?

        public init(type: OpenAI.RealtimeTranslationSessionCreateRequest.Audio.Input.NoiseReduction.TypeValue, strength: Double? = nil) {
            self.type = type
            self.strength = strength
        }
    }
}

extension OpenAI.RealtimeTranslationSessionCreateRequest.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var transcription: OpenAI.RealtimeTranslationSessionCreateRequest.Audio.Input.Transcription?
        public var noiseReduction: OpenAI.RealtimeTranslationSessionCreateRequest.Audio.Input.NoiseReduction?

        public init(
            transcription: OpenAI.RealtimeTranslationSessionCreateRequest.Audio.Input.Transcription? = nil,
            noiseReduction: OpenAI.RealtimeTranslationSessionCreateRequest.Audio.Input.NoiseReduction? = nil
        ) {
            self.transcription = transcription
            self.noiseReduction = noiseReduction
        }
    }
}

extension OpenAI.RealtimeTranslationSessionCreateRequest.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        public var language: String?

        public init(language: String? = nil) {
            self.language = language
        }
    }
}

extension OpenAI.RealtimeTranslationSessionCreateRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var input: OpenAI.RealtimeTranslationSessionCreateRequest.Audio.Input?
        public var output: OpenAI.RealtimeTranslationSessionCreateRequest.Audio.Output?

        public init(input: OpenAI.RealtimeTranslationSessionCreateRequest.Audio.Input? = nil, output: OpenAI.RealtimeTranslationSessionCreateRequest.Audio.Output? = nil) {
            self.input = input
            self.output = output
        }
    }
}
