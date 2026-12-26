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

extension OpenAIContracts4.Agents.HistoryStores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func get(storeId: String, _ query: OpenAIContracts4.Agents.HistoryStores.Sessions.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.HistoryStoreSessionList
        }
    }
}

extension OpenAIContracts4.Agents.HistoryStores.Sessions: HTTP.Interface {}

extension OpenAIContracts4.Agents.HistoryStores.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/history_stores"
        \.storeId
        "sessions"
        HTTP.Query.form(OpenAIContracts4.Agents.HistoryStores.Sessions.Request.GetQuery.self)
    }
}

extension OpenAIContracts4.Agents.HistoryStores.Sessions {
    public enum Request {}
}

extension OpenAIContracts4.Agents.HistoryStores.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var page: String?

        public init(limit: Int64? = nil, page: String? = nil) {
            self.limit = limit
            self.page = page
        }
    }
}
