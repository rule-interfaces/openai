public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageAudioTranscriptionsResult: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.UsageAudioTranscriptionsResult.Object
        public var seconds: Int64
        public var numModelRequests: Int64
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var model: String?

        public init(seconds: Int64, numModelRequests: Int64, projectId: String? = nil, userId: String? = nil, apiKeyId: String? = nil, model: String? = nil) {
            self.seconds = seconds
            self.numModelRequests = numModelRequests
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
            self.object = .organizationUsageAudioTranscriptionsResult
        }

        private init(object: OpenAI.UsageAudioTranscriptionsResult.Object, seconds: Int64, numModelRequests: Int64, projectId: String?, userId: String?, apiKeyId: String?, model: String?) {
            self.object = object
            self.seconds = seconds
            self.numModelRequests = numModelRequests
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
        }
    }
}

extension OpenAI.UsageAudioTranscriptionsResult.Object {
    public var description: String { rawValue }
}

extension OpenAI.UsageAudioTranscriptionsResult {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationUsageAudioTranscriptionsResult = "organization.usage.audio_transcriptions.result"
    }
}
