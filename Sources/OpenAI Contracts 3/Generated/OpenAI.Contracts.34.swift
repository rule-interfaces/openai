public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAIContracts3.Realtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TranscriptionSessions: TranscriptionSessions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.RealtimeTranscriptionSessionCreateResponse
        }
    }
}

extension OpenAIContracts3.Realtime.TranscriptionSessions: HTTP.Interface {}

extension OpenAIContracts3.Realtime.TranscriptionSessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/transcription_sessions"
        HTTP.Body.json(OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.self)
    }
}

extension OpenAIContracts3.Realtime.TranscriptionSessions {
    public enum Request {}
}

extension OpenAIContracts3.Realtime.TranscriptionSessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var turnDetection: OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.TurnDetection?
        public var inputAudioNoiseReduction: OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.InputAudioNoiseReduction?
        public var inputAudioFormat: OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.InputAudioFormat?
        public var inputAudioTranscription: OpenAI.AudioTranscription?
        public var include: [String]?

        public init(
            turnDetection: OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.TurnDetection? = nil,
            inputAudioNoiseReduction: OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.InputAudioNoiseReduction? = nil,
            inputAudioFormat: OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.InputAudioFormat? = nil,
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

extension OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.InputAudioNoiseReduction.TypeValue {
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

extension OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.InputAudioNoiseReduction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nearField
        case farField
        case other(String)
    }
}

extension OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.InputAudioFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pcm16": .pcm16
            case "g711_ulaw": .g711Ulaw
            case "g711_alaw": .g711Alaw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pcm16: "pcm16"
        case .g711Ulaw: "g711_ulaw"
        case .g711Alaw: "g711_alaw"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create {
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

extension OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudioNoiseReduction: Hashable, Sendable, JSON.Coded {
        public var type: OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.InputAudioNoiseReduction.TypeValue?

        public init(type: OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.InputAudioNoiseReduction.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create {
    public enum InputAudioFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pcm16
        case g711Ulaw
        case g711Alaw
        case other(String)
    }
}
