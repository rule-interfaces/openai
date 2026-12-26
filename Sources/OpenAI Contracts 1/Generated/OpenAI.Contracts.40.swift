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
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenAIContracts1.Organization.Usage.Images.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.UsageResponse
        }
    }
}

extension OpenAIContracts1.Organization.Usage.Images: HTTP.Interface {}

extension OpenAIContracts1.Organization.Usage.Images.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/usage/images"
        HTTP.Query.form(OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.self)
    }
}

extension OpenAIContracts1.Organization.Usage.Images {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Usage.Images.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Int64
        public var endTime: Int64?
        public var bucketWidth: OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.BucketWidth?
        public var sources: [OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.Sources]?
        public var sizes: [OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.Sizes]?
        public var projectIds: [String]?
        public var userIds: [String]?
        public var apiKeyIds: [String]?
        public var models: [String]?
        public var groupBy: [OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.GroupBy]?
        public var limit: Int64?
        public var page: String?

        public init(
            startTime: Int64,
            endTime: Int64? = nil,
            bucketWidth: OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.BucketWidth? = nil,
            sources: [OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.Sources]? = nil,
            sizes: [OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.Sizes]? = nil,
            projectIds: [String]? = nil,
            userIds: [String]? = nil,
            apiKeyIds: [String]? = nil,
            models: [String]? = nil,
            groupBy: [OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.GroupBy]? = nil,
            limit: Int64? = nil,
            page: String? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.bucketWidth = bucketWidth
            self.sources = sources
            self.sizes = sizes
            self.projectIds = projectIds
            self.userIds = userIds
            self.apiKeyIds = apiKeyIds
            self.models = models
            self.groupBy = groupBy
            self.limit = limit
            self.page = page
        }
    }
}

extension OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.BucketWidth {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.Sources {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.Sizes {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Usage.Images.Request.GetQuery.GroupBy {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Usage.Images.Request.GetQuery {
    public enum BucketWidth: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1M = "1m"
        case _1H = "1h"
        case _1D = "1d"
    }
}

extension OpenAIContracts1.Organization.Usage.Images.Request.GetQuery {
    public enum Sources: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case imageGeneration = "image.generation"
        case imageEdit = "image.edit"
        case imageVariation = "image.variation"
    }
}

extension OpenAIContracts1.Organization.Usage.Images.Request.GetQuery {
    public enum Sizes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _256X256 = "256x256"
        case _512X512 = "512x512"
        case _1024X1024 = "1024x1024"
        case _1792X1792 = "1792x1792"
        case _1024X1792 = "1024x1792"
    }
}

extension OpenAIContracts1.Organization.Usage.Images.Request.GetQuery {
    public enum GroupBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case projectId = "project_id"
        case userId = "user_id"
        case apiKeyId = "api_key_id"
        case model
        case size
        case source
    }
}
