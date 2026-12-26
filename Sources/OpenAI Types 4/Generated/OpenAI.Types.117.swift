public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageTimeBucket: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.UsageTimeBucket.Object
        public var startTime: Int64
        public var endTime: Int64
        public var results: [OpenAI.UsageTimeBucket.Results]

        public init(startTime: Int64, endTime: Int64, results: [OpenAI.UsageTimeBucket.Results]) {
            self.startTime = startTime
            self.endTime = endTime
            self.results = results
            self.object = .bucket
        }

        private init(object: OpenAI.UsageTimeBucket.Object, startTime: Int64, endTime: Int64, results: [OpenAI.UsageTimeBucket.Results]) {
            self.object = object
            self.startTime = startTime
            self.endTime = endTime
            self.results = results
        }
    }
}

extension OpenAI.UsageTimeBucket.Object {
    public var description: String { rawValue }
}

extension OpenAI.UsageTimeBucket.Results {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("organization.usage.completions.result") {
                    return .organizationUsageCompletionsResult(try OpenAI.UsageCompletionsResult.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("organization.usage.embeddings.result") {
                    return .organizationUsageEmbeddingsResult(try OpenAI.UsageEmbeddingsResult.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("organization.usage.moderations.result") {
                    return .organizationUsageModerationsResult(try OpenAI.UsageModerationsResult.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("organization.usage.images.result") { return .organizationUsageImagesResult(try OpenAI.UsageImagesResult.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("organization.usage.audio_speeches.result") {
                    return .organizationUsageAudioSpeechesResult(try OpenAI.UsageAudioSpeechesResult.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("organization.usage.audio_transcriptions.result") {
                    return .organizationUsageAudioTranscriptionsResult(try OpenAI.UsageAudioTranscriptionsResult.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("organization.usage.web_searches.result") {
                    return .organizationUsageWebSearchesResult(try OpenAI.UsageWebSearchCallsResult.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("organization.usage.vector_stores.result") {
                    return .organizationUsageVectorStoresResult(try OpenAI.UsageVectorStoresResult.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("organization.usage.code_interpreter_sessions.result") {
                    return .organizationUsageCodeInterpreterSessionsResult(try OpenAI.UsageCodeInterpreterSessionsResult.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("organization.usage.file_searches.result") {
                    return .organizationUsageFileSearchesResult(try OpenAI.UsageFileSearchCallsResult.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("organization.costs.result") { return .organizationCostsResult(try OpenAI.CostsResult.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .organizationUsageCompletionsResult(let value): try OpenAI.UsageCompletionsResult.coder.json(value)
                case .organizationUsageEmbeddingsResult(let value): try OpenAI.UsageEmbeddingsResult.coder.json(value)
                case .organizationUsageModerationsResult(let value): try OpenAI.UsageModerationsResult.coder.json(value)
                case .organizationUsageImagesResult(let value): try OpenAI.UsageImagesResult.coder.json(value)
                case .organizationUsageAudioSpeechesResult(let value): try OpenAI.UsageAudioSpeechesResult.coder.json(value)
                case .organizationUsageAudioTranscriptionsResult(let value): try OpenAI.UsageAudioTranscriptionsResult.coder.json(value)
                case .organizationUsageVectorStoresResult(let value): try OpenAI.UsageVectorStoresResult.coder.json(value)
                case .organizationUsageCodeInterpreterSessionsResult(let value): try OpenAI.UsageCodeInterpreterSessionsResult.coder.json(value)
                case .organizationUsageFileSearchesResult(let value): try OpenAI.UsageFileSearchCallsResult.coder.json(value)
                case .organizationUsageWebSearchesResult(let value): try OpenAI.UsageWebSearchCallsResult.coder.json(value)
                case .organizationCostsResult(let value): try OpenAI.CostsResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.UsageTimeBucket {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bucket
    }
}

extension OpenAI.UsageTimeBucket {
    public enum Results: Hashable, Sendable, JSON.Coded {
        indirect case organizationUsageCompletionsResult(OpenAI.UsageCompletionsResult)
        indirect case organizationUsageEmbeddingsResult(OpenAI.UsageEmbeddingsResult)
        indirect case organizationUsageModerationsResult(OpenAI.UsageModerationsResult)
        indirect case organizationUsageImagesResult(OpenAI.UsageImagesResult)
        indirect case organizationUsageAudioSpeechesResult(OpenAI.UsageAudioSpeechesResult)
        indirect case organizationUsageAudioTranscriptionsResult(OpenAI.UsageAudioTranscriptionsResult)
        indirect case organizationUsageVectorStoresResult(OpenAI.UsageVectorStoresResult)
        indirect case organizationUsageCodeInterpreterSessionsResult(OpenAI.UsageCodeInterpreterSessionsResult)
        indirect case organizationUsageFileSearchesResult(OpenAI.UsageFileSearchCallsResult)
        indirect case organizationUsageWebSearchesResult(OpenAI.UsageWebSearchCallsResult)
        indirect case organizationCostsResult(OpenAI.CostsResult)
        case other(JSON)
    }
}
