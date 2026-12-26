public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageWebSearchCallsResult: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.UsageWebSearchCallsResult.Object
        public var numModelRequests: Int64
        public var numRequests: Int64
        public var apiSource: OpenAI.UsageWebSearchCallsResult.ApiSource?
        public var projectId: String?
        public var userId: String?
        public var apiKeyId: String?
        public var model: String?
        public var contextLevel: String?

        public init(
            numModelRequests: Int64,
            numRequests: Int64,
            apiSource: OpenAI.UsageWebSearchCallsResult.ApiSource? = nil,
            projectId: String? = nil,
            userId: String? = nil,
            apiKeyId: String? = nil,
            model: String? = nil,
            contextLevel: String? = nil
        ) {
            self.numModelRequests = numModelRequests
            self.numRequests = numRequests
            self.apiSource = apiSource
            self.projectId = projectId
            self.userId = userId
            self.apiKeyId = apiKeyId
            self.model = model
            self.contextLevel = contextLevel
            self.object = .organizationUsageWebSearchesResult
        }

        private init(
            object: OpenAI.UsageWebSearchCallsResult.Object,
            numModelRequests: Int64,
            numRequests: Int64,
            apiSource: OpenAI.UsageWebSearchCallsResult.ApiSource?,
            projectId: String?,
            userId: String?,
            apiKeyId: String?,
            model: String?,
            contextLevel: String?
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

extension OpenAI.UsageWebSearchCallsResult.ApiSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agents_api": .agentsApi
            case "unlabeled": .unlabeled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agentsApi: "agents_api"
        case .unlabeled: "unlabeled"
        case .other(let value): value
        }
    }
}

extension OpenAI.UsageWebSearchCallsResult.Object {
    public var description: String { rawValue }
}

extension OpenAI.UsageWebSearchCallsResult {
    public enum ApiSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agentsApi
        case unlabeled
        case other(String)
    }
}

extension OpenAI.UsageWebSearchCallsResult {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationUsageWebSearchesResult = "organization.usage.web_searches.result"
    }
}
