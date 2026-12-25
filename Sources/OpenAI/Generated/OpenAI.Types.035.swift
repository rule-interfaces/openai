public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTranscriptionResponseJson: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var languages: [OpenAI.TranscriptionLanguage]?
        public var logprobs: [OpenAI.CreateTranscriptionResponseJson.Logprobs]?
        public var usage: OpenAI.CreateTranscriptionResponseJson.Usage?

        public init(
            text: String,
            languages: [OpenAI.TranscriptionLanguage]? = nil,
            logprobs: [OpenAI.CreateTranscriptionResponseJson.Logprobs]? = nil,
            usage: OpenAI.CreateTranscriptionResponseJson.Usage? = nil
        ) {
            self.text = text
            self.languages = languages
            self.logprobs = logprobs
            self.usage = usage
        }
    }
}

extension OpenAI.CreateTranscriptionResponseJson {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logprobs: Hashable, Sendable, JSON.Coded {
        public var token: String?
        public var logprob: Double?
        public var bytes: [Double]?

        public init(token: String? = nil, logprob: Double? = nil, bytes: [Double]? = nil) {
            self.token = token
            self.logprob = logprob
            self.bytes = bytes
        }
    }
}

extension OpenAI.CreateTranscriptionResponseJson {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case transcriptTextUsageTokens(OpenAI.TranscriptTextUsageTokens)
        indirect case transcriptTextUsageDuration(OpenAI.TranscriptTextUsageDuration)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("tokens") { return .transcriptTextUsageTokens(try OpenAI.TranscriptTextUsageTokens.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("duration") { return .transcriptTextUsageDuration(try OpenAI.TranscriptTextUsageDuration.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .transcriptTextUsageTokens(let value): try OpenAI.TranscriptTextUsageTokens.coder.json(value)
                    case .transcriptTextUsageDuration(let value): try OpenAI.TranscriptTextUsageDuration.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTranscriptionResponseDiarizedJson: Hashable, Sendable, JSON.Coded {
        public var task: String
        public var duration: Double
        public var text: String
        public var segments: [OpenAI.TranscriptionDiarizedSegment]
        public var usage: OpenAI.CreateTranscriptionResponseDiarizedJson.Usage?

        public init(task: String, duration: Double, text: String, segments: [OpenAI.TranscriptionDiarizedSegment], usage: OpenAI.CreateTranscriptionResponseDiarizedJson.Usage? = nil) {
            self.task = task
            self.duration = duration
            self.text = text
            self.segments = segments
            self.usage = usage
        }
    }
}

extension OpenAI.CreateTranscriptionResponseDiarizedJson {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case transcriptTextUsageTokens(OpenAI.TranscriptTextUsageTokens)
        indirect case transcriptTextUsageDuration(OpenAI.TranscriptTextUsageDuration)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("tokens") { return .transcriptTextUsageTokens(try OpenAI.TranscriptTextUsageTokens.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("duration") { return .transcriptTextUsageDuration(try OpenAI.TranscriptTextUsageDuration.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .transcriptTextUsageTokens(let value): try OpenAI.TranscriptTextUsageTokens.coder.json(value)
                    case .transcriptTextUsageDuration(let value): try OpenAI.TranscriptTextUsageDuration.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
