public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Realtime {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TranscriptionSessions: TranscriptionSessions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Realtime.TranscriptionSessions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.RealtimeTranscriptionSessionCreateResponse
        }
    }
}

extension OpenAI.API.Realtime.TranscriptionSessions: HTTP.Interface {}

extension OpenAI.API.Realtime.TranscriptionSessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/transcription_sessions"
        HTTP.Body.json(OpenAI.API.Realtime.TranscriptionSessions.Request.Create.self)
    }
}

extension OpenAI.API.Realtime.TranscriptionSessions {
    public enum Request {}
}

extension OpenAI.API.Realtime.TranscriptionSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var turnDetection: OpenAI.API.Realtime.TranscriptionSessions.Request.Create.TurnDetection?
        public var inputAudioNoiseReduction: OpenAI.API.Realtime.TranscriptionSessions.Request.Create.InputAudioNoiseReduction?
        public var inputAudioFormat: OpenAI.API.Realtime.TranscriptionSessions.Request.Create.InputAudioFormat?
        public var inputAudioTranscription: OpenAI.AudioTranscription?
        public var include: [String]?

        public init(
            turnDetection: OpenAI.API.Realtime.TranscriptionSessions.Request.Create.TurnDetection? = nil,
            inputAudioNoiseReduction: OpenAI.API.Realtime.TranscriptionSessions.Request.Create.InputAudioNoiseReduction? = nil,
            inputAudioFormat: OpenAI.API.Realtime.TranscriptionSessions.Request.Create.InputAudioFormat? = nil,
            inputAudioTranscription: OpenAI.AudioTranscription? = nil,
            include: [String]? = nil
        ) {
            self.turnDetection = turnDetection
            self.inputAudioNoiseReduction = inputAudioNoiseReduction
            self.inputAudioFormat = inputAudioFormat
            self.inputAudioTranscription = inputAudioTranscription
            self.include = include
        }
    }
}

extension OpenAI.API.Realtime.TranscriptionSessions.Request.Create.InputAudioNoiseReduction {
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

extension OpenAI.API.Realtime.TranscriptionSessions.Request.Create {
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

extension OpenAI.API.Realtime.TranscriptionSessions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudioNoiseReduction: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.API.Realtime.TranscriptionSessions.Request.Create.InputAudioNoiseReduction.TypeValue?

        public init(type: OpenAI.API.Realtime.TranscriptionSessions.Request.Create.InputAudioNoiseReduction.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension OpenAI.API.Realtime.TranscriptionSessions.Request.Create {
    public enum InputAudioFormat: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pcm16
        case g711Ulaw
        case g711Alaw
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "pcm16": .pcm16
                case "g711_ulaw": .g711Ulaw
                case "g711_alaw": .g711Alaw
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .pcm16: "pcm16"
            case .g711Ulaw: "g711_ulaw"
            case .g711Alaw: "g711_alaw"
            case .other(let value): value
            }
        }
    }
}
