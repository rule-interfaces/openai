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
    public struct VectorStores: VectorStores.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenAIContracts1.Organization.Usage.VectorStores.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.UsageResponse
        }
    }
}

extension OpenAIContracts1.Organization.Usage.VectorStores: HTTP.Interface {}

extension OpenAIContracts1.Organization.Usage.VectorStores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/usage/vector_stores"
        HTTP.Query.form(OpenAIContracts1.Organization.Usage.VectorStores.Request.GetQuery.self)
    }
}

extension OpenAIContracts1.Organization.Usage.VectorStores {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Usage.VectorStores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Int64
        public var endTime: Int64?
        public var bucketWidth: OpenAIContracts1.Organization.Usage.VectorStores.Request.GetQuery.BucketWidth?
        public var projectIds: [String]?
        public var groupBy: [String]?
        public var limit: Int64?
        public var page: String?

        public init(
            startTime: Int64,
            endTime: Int64? = nil,
            bucketWidth: OpenAIContracts1.Organization.Usage.VectorStores.Request.GetQuery.BucketWidth? = nil,
            projectIds: [String]? = nil,
            groupBy: [String]? = nil,
            limit: Int64? = nil,
            page: String? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.bucketWidth = bucketWidth
            self.projectIds = projectIds
            self.groupBy = groupBy
            self.limit = limit
            self.page = page
        }
    }
}

extension OpenAIContracts1.Organization.Usage.VectorStores.Request.GetQuery.BucketWidth {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Usage.VectorStores.Request.GetQuery {
    public enum BucketWidth: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1M = "1m"
        case _1H = "1h"
        case _1D = "1d"
    }
}
