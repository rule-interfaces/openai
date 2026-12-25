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
    public struct CodeInterpreterSessions: CodeInterpreterSessions.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenAI.API.Organization.Usage.CodeInterpreterSessions.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.UsageResponse
        }
    }
}

extension OpenAI.API.Organization.Usage.CodeInterpreterSessions: HTTP.Interface {}

extension OpenAI.API.Organization.Usage.CodeInterpreterSessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/usage/code_interpreter_sessions"
        HTTP.Query.form(OpenAI.API.Organization.Usage.CodeInterpreterSessions.Request.GetQuery.self)
    }
}

extension OpenAI.API.Organization.Usage.CodeInterpreterSessions {
    public enum Request {}
}

extension OpenAI.API.Organization.Usage.CodeInterpreterSessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Int64
        public var endTime: Int64?
        public var bucketWidth: OpenAI.API.Organization.Usage.CodeInterpreterSessions.Request.GetQuery.BucketWidth?
        public var projectIds: [String]?
        public var groupBy: [String]?
        public var limit: Int64?
        public var page: String?

        public init(
            startTime: Int64,
            endTime: Int64? = nil,
            bucketWidth: OpenAI.API.Organization.Usage.CodeInterpreterSessions.Request.GetQuery.BucketWidth? = nil,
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

extension OpenAI.API.Organization.Usage.CodeInterpreterSessions.Request.GetQuery {
    public enum BucketWidth: String, Hashable, Sendable, Form.Coded {
        case _1M = "1m"
        case _1H = "1h"
        case _1D = "1d"
    }
}
