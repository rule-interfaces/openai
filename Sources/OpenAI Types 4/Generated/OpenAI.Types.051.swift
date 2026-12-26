public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeTranscriptionSessionCreateResponse: Hashable, Sendable, JSON.Coded {
        public var clientSecret: OpenAI.RealtimeTranscriptionSessionCreateResponse.ClientSecret
        public var modalities: JSON?
        public var inputAudioFormat: String?
        public var inputAudioTranscription: OpenAI.AudioTranscriptionResponse?
        public var turnDetection: OpenAI.RealtimeTranscriptionSessionCreateResponse.TurnDetection?

        public init(
            clientSecret: OpenAI.RealtimeTranscriptionSessionCreateResponse.ClientSecret,
            modalities: JSON? = nil,
            inputAudioFormat: String? = nil,
            inputAudioTranscription: OpenAI.AudioTranscriptionResponse? = nil,
            turnDetection: OpenAI.RealtimeTranscriptionSessionCreateResponse.TurnDetection? = nil
        ) {
            self.clientSecret = clientSecret
            self.modalities = modalities
            self.inputAudioFormat = inputAudioFormat
            self.inputAudioTranscription = inputAudioTranscription
            self.turnDetection = turnDetection
        }
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSecret: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var expiresAt: Int64

        public init(value: String, expiresAt: Int64) {
            self.value = value
            self.expiresAt = expiresAt
        }
    }
}

extension OpenAI.RealtimeTranscriptionSessionCreateResponse {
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
