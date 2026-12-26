public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageImagesResult: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.UsageImagesResult.Object
        public var images: Int64
        public var numModelRequests: Int64
        public var source: String?
        public var size: String?
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var model: String?

        public init(
            images: Int64,
            numModelRequests: Int64,
            source: String? = nil,
            size: String? = nil,
            projectId: String? = nil,
            userId: String? = nil,
            apiKeyId: String? = nil,
            model: String? = nil
        ) {
            self.images = images
            self.numModelRequests = numModelRequests
            self.source = source
            self.size = size
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
            self.object = .organizationUsageImagesResult
        }

        private init(
            object: OpenAI.UsageImagesResult.Object,
            images: Int64,
            numModelRequests: Int64,
            source: String?,
            size: String?,
            projectId: String?,
            userId: String?,
            apiKeyId: String?,
            model: String?
        ) {
            self.object = object
            self.images = images
            self.numModelRequests = numModelRequests
            self.source = source
            self.size = size
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
        }
    }
}

extension OpenAI.UsageImagesResult.Object {
    public var description: String { rawValue }
}

extension OpenAI.UsageImagesResult {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationUsageImagesResult = "organization.usage.images.result"
    }
}
