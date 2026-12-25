public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Agents {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HistoryStores: HistoryStores.Interface, Sendable {
        public protocol Interface {
            var sessions: OpenAI.API.Agents.HistoryStores.Sessions { get }
            func get(_ query: OpenAI.API.Agents.HistoryStores.Request.GetQueryQuery) async throws(OpenAI.Failure) -> OpenAI.HistoryStoreList
            func create(_ request: OpenAI.API.Agents.HistoryStores.Request.Create) async throws(OpenAI.Failure) -> OpenAI.HistoryStoreResource
            func get(storeId: String) async throws(OpenAI.Failure) -> OpenAI.HistoryStoreResource
            func update(storeId: String, _ request: OpenAI.API.Agents.HistoryStores.Request.Update) async throws(OpenAI.Failure) -> OpenAI.HistoryStoreResource
            func delete(storeId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedHistoryStoreResource
        }
    }
}

extension OpenAI.API.Agents.HistoryStores: HTTP.Interface {}

extension OpenAI.API.Agents.HistoryStores.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/history_stores"
        HTTP.Query.form(OpenAI.API.Agents.HistoryStores.Request.GetQueryQuery.self)
    }
}

extension OpenAI.API.Agents.HistoryStores.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/history_stores"
        HTTP.Body.json(OpenAI.API.Agents.HistoryStores.Request.Create.self)
    }
}

extension OpenAI.API.Agents.HistoryStores.GetStoreId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/history_stores"
        \.storeId
    }
}

extension OpenAI.API.Agents.HistoryStores.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/history_stores"
        \.storeId
        HTTP.Body.json(OpenAI.API.Agents.HistoryStores.Request.Update.self)
    }
}

extension OpenAI.API.Agents.HistoryStores.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/agents/history_stores"
        \.storeId
    }
}

extension OpenAI.API.Agents.HistoryStores {
    public enum Request {}
}

extension OpenAI.API.Agents.HistoryStores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var page: String?

        public init(limit: Int64? = nil, page: String? = nil) {
            self.limit = limit
            self.page = page
        }
    }
}

extension OpenAI.API.Agents.HistoryStores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var metadata: [String: String]?

        public init(name: String? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.metadata = metadata
        }
    }
}

extension OpenAI.API.Agents.HistoryStores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var metadata: [String: String]?

        public init(name: String? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.metadata = metadata
        }
    }
}
