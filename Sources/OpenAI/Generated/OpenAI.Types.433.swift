public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageFileSearchCallsResult: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var numRequests: Int64
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var vectorStoreId: String?

        public init(object: String, numRequests: Int64, projectId: String? = nil, userId: String? = nil, apiKeyId: String? = nil, vectorStoreId: String? = nil) {
            self.object = object
            self.numRequests = numRequests
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.vectorStoreId = vectorStoreId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageWebSearchCallsResult: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var numModelRequests: Int64
        public var numRequests: Int64
        public var apiSource: OpenAI.UsageWebSearchCallsResult.ApiSource?
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var model: String?
        public var contextLevel: String?

        public init(
            object: String,
            numModelRequests: Int64,
            numRequests: Int64,
            apiSource: OpenAI.UsageWebSearchCallsResult.ApiSource? = nil,
            projectId: String? = nil,
            userId: String? = nil,
            apiKeyId: String? = nil,
            model: String? = nil,
            contextLevel: String? = nil
        ) {
            self.object = object
            self.numModelRequests = numModelRequests
            self.numRequests = numRequests
            self.apiSource = apiSource
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
            self.contextLevel = contextLevel
        }
    }
}

extension OpenAI.UsageWebSearchCallsResult {
    public enum ApiSource: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case agentsApi
        case unlabeled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "agents_api": .agentsApi
                case "unlabeled": .unlabeled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .agentsApi: "agents_api"
            case .unlabeled: "unlabeled"
            case .other(let value): value
            }
        }
    }
}
