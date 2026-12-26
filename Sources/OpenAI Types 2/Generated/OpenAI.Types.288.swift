public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageAudioSpeechesResult: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.UsageAudioSpeechesResult.Object
        public var characters: Int64
        public var numModelRequests: Int64
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var model: String?

        public init(characters: Int64, numModelRequests: Int64, projectId: String? = nil, userId: String? = nil, apiKeyId: String? = nil, model: String? = nil) {
            self.characters = characters
            self.numModelRequests = numModelRequests
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
            self.object = .organizationUsageAudioSpeechesResult
        }

        private init(object: OpenAI.UsageAudioSpeechesResult.Object, characters: Int64, numModelRequests: Int64, projectId: String?, userId: String?, apiKeyId: String?, model: String?) {
            self.object = object
            self.characters = characters
            self.numModelRequests = numModelRequests
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
        }
    }
}

extension OpenAI.UsageAudioSpeechesResult.Object {
    public var description: String { rawValue }
}

extension OpenAI.UsageAudioSpeechesResult {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationUsageAudioSpeechesResult = "organization.usage.audio_speeches.result"
    }
}
