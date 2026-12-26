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
public import OpenAI_Types_3

extension OpenAIContracts3.FineTuning.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(fineTuningJobId: String, _ query: OpenAIContracts3.FineTuning.Jobs.Events.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ListFineTuningJobEventsResponse
        }
    }
}

extension OpenAIContracts3.FineTuning.Jobs.Events: HTTP.Interface {}

extension OpenAIContracts3.FineTuning.Jobs.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fine_tuning/jobs"
        \.fineTuningJobId
        "events"
        HTTP.Query.form(OpenAIContracts3.FineTuning.Jobs.Events.Request.ListQuery.self)
    }
}

extension OpenAIContracts3.FineTuning.Jobs.Events {
    public enum Request {}
}

extension OpenAIContracts3.FineTuning.Jobs.Events.Request {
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
