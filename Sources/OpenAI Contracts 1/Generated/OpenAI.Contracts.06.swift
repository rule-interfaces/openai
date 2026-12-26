import Coder_Macros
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

extension OpenAIContracts1.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Costs: Costs.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenAIContracts1.Organization.Costs.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.PublicOrganizationCostsResource
        }
    }
}

extension OpenAIContracts1.Organization.Costs: HTTP.Interface {}

extension OpenAIContracts1.Organization.Costs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/costs"
        HTTP.Query.form(OpenAIContracts1.Organization.Costs.Request.GetQuery.self)
    }
}

extension OpenAIContracts1.Organization.Costs {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Costs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Int64
        @Absent(OpenAIContracts1.Organization.Costs.Request.GetQuery.BucketWidth._1D)
        public let bucketWidth: OpenAIContracts1.Organization.Costs.Request.GetQuery.BucketWidth
        public var endTime: Int64?
        public var projectIds: [String]?
        public var apiKeyIds: [String]?
        public var lineItems: [String]?
        public var groupBy: [OpenAIContracts1.Organization.Costs.Request.GetQuery.GroupBy]?
        public var modelFamilies: OpenAIContracts1.Organization.Costs.Request.GetQuery.ModelFamilies?
        public var apiSource: OpenAIContracts1.Organization.Costs.Request.GetQuery.ApiSource?
        public var limit: Int64?
        public var page: String?

        public init(
            startTime: Int64,
            endTime: Int64? = nil,
            projectIds: [String]? = nil,
            apiKeyIds: [String]? = nil,
            lineItems: [String]? = nil,
            groupBy: [OpenAIContracts1.Organization.Costs.Request.GetQuery.GroupBy]? = nil,
            modelFamilies: OpenAIContracts1.Organization.Costs.Request.GetQuery.ModelFamilies? = nil,
            apiSource: OpenAIContracts1.Organization.Costs.Request.GetQuery.ApiSource? = nil,
            limit: Int64? = nil,
            page: String? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.projectIds = projectIds
            self.apiKeyIds = apiKeyIds
            self.lineItems = lineItems
            self.groupBy = groupBy
            self.modelFamilies = modelFamilies
            self.apiSource = apiSource
            self.limit = limit
            self.page = page
            self.bucketWidth = ._1D
        }

        private init(
            startTime: Int64,
            bucketWidth: OpenAIContracts1.Organization.Costs.Request.GetQuery.BucketWidth,
            endTime: Int64?,
            projectIds: [String]?,
            apiKeyIds: [String]?,
            lineItems: [String]?,
            groupBy: [OpenAIContracts1.Organization.Costs.Request.GetQuery.GroupBy]?,
            modelFamilies: OpenAIContracts1.Organization.Costs.Request.GetQuery.ModelFamilies?,
            apiSource: OpenAIContracts1.Organization.Costs.Request.GetQuery.ApiSource?,
            limit: Int64?,
            page: String?
        ) {
            self.startTime = startTime
            self.bucketWidth = bucketWidth
            self.endTime = endTime
            self.projectIds = projectIds
            self.apiKeyIds = apiKeyIds
            self.lineItems = lineItems
            self.groupBy = groupBy
            self.modelFamilies = modelFamilies
            self.apiSource = apiSource
            self.limit = limit
            self.page = page
        }
    }
}

extension OpenAIContracts1.Organization.Costs.Request.GetQuery.BucketWidth {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Costs.Request.GetQuery.GroupBy {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Costs.Request.GetQuery.ModelFamilies {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(String.fields, node) { return .any(value) }
                if let value = OpenAI.read(Form.Repeated(String.fields), node) { return .list(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .any(let value): try String.fields.serialize(value, into: &node)
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenAIContracts1.Organization.Costs.Request.GetQuery.ApiSource {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Costs.Request.GetQuery {
    public enum BucketWidth: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1D = "1d"
    }
}

extension OpenAIContracts1.Organization.Costs.Request.GetQuery {
    public enum GroupBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case projectId = "project_id"
        case userId = "user_id"
        case lineItem = "line_item"
        case apiKeyId = "api_key_id"
        case modelFamily = "model_family"
        case apiSource = "api_source"
        case completionWindow = "completion_window"
    }
}

extension OpenAIContracts1.Organization.Costs.Request.GetQuery {
    public indirect enum ModelFamilies: Hashable, Sendable, Form.Coded {
        case any(String)
        case list([String])
    }
}

extension OpenAIContracts1.Organization.Costs.Request.GetQuery {
    public enum ApiSource: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case agentsApi = "agents_api"
        case unlabeled
    }
}
