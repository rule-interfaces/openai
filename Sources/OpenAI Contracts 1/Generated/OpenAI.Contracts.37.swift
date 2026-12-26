public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAIContracts1.Organization.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.UsageResponse
        }
    }
}

extension OpenAIContracts1.Organization.Usage.Completions: HTTP.Interface {}

extension OpenAIContracts1.Organization.Usage.Completions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/usage/completions"
        HTTP.Query.form(OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery.self)
    }
}

extension OpenAIContracts1.Organization.Usage.Completions {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Usage.Completions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Int64
        public var endTime: Int64?
        public var bucketWidth: OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery.BucketWidth?
        public var projectIds: [String]?
        public var userIds: [String]?
        public var apiKeyIds: [String]?
        public var models: [String]?
        public var batch: Bool?
        public var apiSource: OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery.ApiSource?
        public var groupBy: [OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery.GroupBy]?
        public var limit: Int64?
        public var page: String?

        public init(
            startTime: Int64,
            endTime: Int64? = nil,
            bucketWidth: OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery.BucketWidth? = nil,
            projectIds: [String]? = nil,
            userIds: [String]? = nil,
            apiKeyIds: [String]? = nil,
            models: [String]? = nil,
            batch: Bool? = nil,
            apiSource: OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery.ApiSource? = nil,
            groupBy: [OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery.GroupBy]? = nil,
            limit: Int64? = nil,
            page: String? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.bucketWidth = bucketWidth
            self.projectIds = projectIds
            self.userIds = userIds
            self.apiKeyIds = apiKeyIds
            self.models = models
            self.batch = batch
            self.apiSource = apiSource
            self.groupBy = groupBy
            self.limit = limit
            self.page = page
        }
    }
}

extension OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery.BucketWidth {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery.ApiSource {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery.GroupBy {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery {
    public enum BucketWidth: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1M = "1m"
        case _1H = "1h"
        case _1D = "1d"
    }
}

extension OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery {
    public enum ApiSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case agentsApi = "agents_api"
        case unlabeled
    }
}

extension OpenAIContracts1.Organization.Usage.Completions.Request.GetQuery {
    public enum GroupBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case projectId = "project_id"
        case userId = "user_id"
        case apiKeyId = "api_key_id"
        case model
        case batch
        case serviceTier = "service_tier"
        case apiSource = "api_source"
        case completionWindow = "completion_window"
    }
}
