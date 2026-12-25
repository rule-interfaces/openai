public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.Organization.Usage {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenAI.API.Organization.Usage.Completions.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.UsageResponse
        }
    }
}

extension OpenAI.API.Organization.Usage.Completions: HTTP.Interface {}

extension OpenAI.API.Organization.Usage.Completions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/usage/completions"
        HTTP.Query.form(OpenAI.API.Organization.Usage.Completions.Request.GetQuery.self)
    }
}

extension OpenAI.API.Organization.Usage.Completions {
    public enum Request {}
}

extension OpenAI.API.Organization.Usage.Completions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Int64
        public var endTime: Int64?
        public var bucketWidth: OpenAI.API.Organization.Usage.Completions.Request.GetQuery.BucketWidth?
        public var projectIds: [String]?
        public var userIds: [String]?
        public var apiKeyIds: [String]?
        public var models: [String]?
        public var batch: Bool?
        public var apiSource: OpenAI.API.Organization.Usage.Completions.Request.GetQuery.ApiSource?
        public var groupBy: [OpenAI.API.Organization.Usage.Completions.Request.GetQuery.GroupBy]?
        public var limit: Int64?
        public var page: String?

        public init(
            startTime: Int64,
            endTime: Int64? = nil,
            bucketWidth: OpenAI.API.Organization.Usage.Completions.Request.GetQuery.BucketWidth? = nil,
            projectIds: [String]? = nil,
            userIds: [String]? = nil,
            apiKeyIds: [String]? = nil,
            models: [String]? = nil,
            batch: Bool? = nil,
            apiSource: OpenAI.API.Organization.Usage.Completions.Request.GetQuery.ApiSource? = nil,
            groupBy: [OpenAI.API.Organization.Usage.Completions.Request.GetQuery.GroupBy]? = nil,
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

extension OpenAI.API.Organization.Usage.Completions.Request.GetQuery {
    public enum BucketWidth: String, Hashable, Sendable, Form.Coded {
        case _1M = "1m"
        case _1H = "1h"
        case _1D = "1d"
    }
}

extension OpenAI.API.Organization.Usage.Completions.Request.GetQuery {
    public enum ApiSource: String, Hashable, Sendable, Form.Coded {
        case agentsApi = "agents_api"
        case unlabeled
    }
}

extension OpenAI.API.Organization.Usage.Completions.Request.GetQuery {
    public enum GroupBy: String, Hashable, Sendable, Form.Coded {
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
