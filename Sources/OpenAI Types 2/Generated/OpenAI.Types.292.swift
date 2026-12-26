public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageFileSearchCallsResult: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.UsageFileSearchCallsResult.Object
        public var numRequests: Int64
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var vectorStoreId: String?

        public init(numRequests: Int64, projectId: String? = nil, userId: String? = nil, apiKeyId: String? = nil, vectorStoreId: String? = nil) {
            self.numRequests = numRequests
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.vectorStoreId = vectorStoreId
            self.object = .organizationUsageFileSearchesResult
        }

        private init(object: OpenAI.UsageFileSearchCallsResult.Object, numRequests: Int64, projectId: String?, userId: String?, apiKeyId: String?, vectorStoreId: String?) {
            self.object = object
            self.numRequests = numRequests
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.vectorStoreId = vectorStoreId
        }
    }
}

extension OpenAI.UsageFileSearchCallsResult.Object {
    public var description: String { rawValue }
}

extension OpenAI.UsageFileSearchCallsResult {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationUsageFileSearchesResult = "organization.usage.file_searches.result"
    }
}
