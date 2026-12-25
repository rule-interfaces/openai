public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeCreateClientSecretResponse: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var expiresAt: Int64
        public var session: OpenAI.RealtimeCreateClientSecretResponse.Session

        public init(value: String, expiresAt: Int64, session: OpenAI.RealtimeCreateClientSecretResponse.Session) {
            self.value = value
            self.expiresAt = expiresAt
            self.session = session
        }
    }
}

extension OpenAI.RealtimeCreateClientSecretResponse {
    public enum Session: Hashable, Sendable, JSON.Coded {
        indirect case realtimeSession(OpenAI.RealtimeSessionCreateResponseGA)
        indirect case realtimeTranscriptionSessionCreateResponseGA(OpenAI.RealtimeTranscriptionSessionCreateResponseGA)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("realtime") && json["object"] == .string("realtime.session") {
                        return .realtimeSession(try OpenAI.RealtimeSessionCreateResponseGA.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("transcription") {
                        return .realtimeTranscriptionSessionCreateResponseGA(try OpenAI.RealtimeTranscriptionSessionCreateResponseGA.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .realtimeSession(let value): try OpenAI.RealtimeSessionCreateResponseGA.coder.json(value)
                    case .realtimeTranscriptionSessionCreateResponseGA(let value): try OpenAI.RealtimeTranscriptionSessionCreateResponseGA.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
