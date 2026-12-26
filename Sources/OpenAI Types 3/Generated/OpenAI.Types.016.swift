public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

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

extension OpenAI.CreateTranscriptionResponseJson.Usage {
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
    }
}
