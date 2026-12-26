public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeTranscriptionSessionCreateRequestGA: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.TypeValue
        public var audio: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio?
        public var include: [String]?

        public init(audio: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio? = nil, include: [String]? = nil) {
            self.audio = audio
            self.include = include
            self.type = .transcription
        }

        private init(type: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.TypeValue, audio: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio?, include: [String]?) {
            self.type = type
            self.audio = audio
            self.include = include
        }
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.NoiseReduction.TypeValue {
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

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.NoiseReduction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nearField
        case farField
        case other(String)
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.ServerVad.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.ServerVad {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serverVad = "server_vad"
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.SemanticVad.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.SemanticVad.Eagerness {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.SemanticVad {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case semanticVad = "semantic_vad"
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.SemanticVad {
    public enum Eagerness: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case auto
        case other(String)
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("server_vad") {
                    return .serverVad(try OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.ServerVad.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("semantic_vad") {
                    return .semanticVad(try OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.SemanticVad.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .serverVad(let value): try OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.ServerVad.coder.json(value)
                case .semanticVad(let value): try OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.SemanticVad.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerVad: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.ServerVad.TypeValue
        public var threshold: Double?
        public var prefixPaddingMs: Int64?
        public var silenceDurationMs: Int64?
        public var createResponse: Bool?
        public var interruptResponse: Bool?
        public var idleTimeoutMs: Int64?

        public init(
            threshold: Double? = nil,
            prefixPaddingMs: Int64? = nil,
            silenceDurationMs: Int64? = nil,
            createResponse: Bool? = nil,
            interruptResponse: Bool? = nil,
            idleTimeoutMs: Int64? = nil
        ) {
            self.threshold = threshold
            self.prefixPaddingMs = prefixPaddingMs
            self.silenceDurationMs = silenceDurationMs
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
            self.idleTimeoutMs = idleTimeoutMs
            self.type = .serverVad
        }

        private init(
            type: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.ServerVad.TypeValue,
            threshold: Double?,
            prefixPaddingMs: Int64?,
            silenceDurationMs: Int64?,
            createResponse: Bool?,
            interruptResponse: Bool?,
            idleTimeoutMs: Int64?
        ) {
            self.type = type
            self.threshold = threshold
            self.prefixPaddingMs = prefixPaddingMs
            self.silenceDurationMs = silenceDurationMs
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
            self.idleTimeoutMs = idleTimeoutMs
        }
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SemanticVad: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.SemanticVad.TypeValue
        public var eagerness: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.SemanticVad.Eagerness?
        public var createResponse: Bool?
        public var interruptResponse: Bool?

        public init(eagerness: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.SemanticVad.Eagerness? = nil, createResponse: Bool? = nil, interruptResponse: Bool? = nil) {
            self.eagerness = eagerness
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
            self.type = .semanticVad
        }

        private init(
            type: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.SemanticVad.TypeValue,
            eagerness: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.SemanticVad.Eagerness?,
            createResponse: Bool?,
            interruptResponse: Bool?
        ) {
            self.type = type
            self.eagerness = eagerness
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
        }
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoiseReduction: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.NoiseReduction.TypeValue?
        public var strength: Double?

        public init(type: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.NoiseReduction.TypeValue? = nil, strength: Double? = nil) {
            self.type = type
            self.strength = strength
        }
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input {
    public enum TurnDetection: Hashable, Sendable, JSON.Coded {
        indirect case serverVad(OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.ServerVad)
        indirect case semanticVad(OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection.SemanticVad)
        case other(JSON)
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.RealtimeAudioFormats?
        public var transcription: OpenAI.AudioTranscription?
        public var noiseReduction: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.NoiseReduction?
        public var turnDetection: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection?

        public init(
            format: OpenAI.RealtimeAudioFormats? = nil,
            transcription: OpenAI.AudioTranscription? = nil,
            noiseReduction: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.NoiseReduction? = nil,
            turnDetection: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input.TurnDetection? = nil
        ) {
            self.format = format
            self.transcription = transcription
            self.noiseReduction = noiseReduction
            self.turnDetection = turnDetection
        }
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transcription
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateRequestGA {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var input: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input?

        public init(input: OpenAI.RealtimeTranscriptionSessionCreateRequestGA.Audio.Input? = nil) {
            self.input = input
        }
    }
}
