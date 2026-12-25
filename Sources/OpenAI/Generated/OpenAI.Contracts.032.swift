public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.FineTuning {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Checkpoints: Checkpoints.Interface, Sendable {
        public protocol Interface {
            var permissions: OpenAI.API.FineTuning.Checkpoints.Permissions { get }
        }
    }
}

extension OpenAI.API.FineTuning.Checkpoints: HTTP.Interface {}

extension OpenAI.API.FineTuning.Jobs {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Checkpoints: Checkpoints.Interface, Sendable {
        public protocol Interface {
            func list(fineTuningJobId: String, _ query: OpenAI.API.FineTuning.Jobs.Checkpoints.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ListFineTuningJobCheckpointsResponse
        }
    }
}

extension OpenAI.API.FineTuning.Jobs.Checkpoints: HTTP.Interface {}

extension OpenAI.API.FineTuning.Jobs.Checkpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fine_tuning/jobs"
        \.fineTuningJobId
        "checkpoints"
        HTTP.Query.form(OpenAI.API.FineTuning.Jobs.Checkpoints.Request.ListQuery.self)
    }
}

extension OpenAI.API.FineTuning.Jobs.Checkpoints {
    public enum Request {}
}

extension OpenAI.API.FineTuning.Jobs.Checkpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?

        public init(after: String? = nil, limit: Int64? = nil) {
            self.after = after
            self.limit = limit
        }
    }
}
