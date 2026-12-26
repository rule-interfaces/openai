public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageModerationsResult: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.UsageModerationsResult.Object
        public var inputTokens: Int64
        public var numModelRequests: Int64
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var model: String?

        public init(inputTokens: Int64, numModelRequests: Int64, projectId: String? = nil, userId: String? = nil, apiKeyId: String? = nil, model: String? = nil) {
            self.inputTokens = inputTokens
            self.numModelRequests = numModelRequests
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
            self.object = .organizationUsageModerationsResult
        }

        private init(object: OpenAI.UsageModerationsResult.Object, inputTokens: Int64, numModelRequests: Int64, projectId: String?, userId: String?, apiKeyId: String?, model: String?) {
            self.object = object
            self.inputTokens = inputTokens
            self.numModelRequests = numModelRequests
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
        }
    }
}

extension OpenAI.UsageModerationsResult.Object {
    public var description: String { rawValue }
}

extension OpenAI.UsageModerationsResult {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationUsageModerationsResult = "organization.usage.moderations.result"
    }
}
