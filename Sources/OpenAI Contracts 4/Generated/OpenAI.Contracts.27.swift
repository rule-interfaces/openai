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
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAIContracts4.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MemoryStores: MemoryStores.Interface, Sendable {
        public protocol Interface {
            var notes: OpenAIContracts4.Agents.MemoryStores.Notes { get }
            func get(_ query: OpenAIContracts4.Agents.MemoryStores.Request.GetQueryQuery) async throws(OpenAI.Failure) -> OpenAI.MemoryStoreList
            func create(_ request: OpenAIContracts4.Agents.MemoryStores.Request.Create) async throws(OpenAI.Failure) -> OpenAI.MemoryStoreResource
            func get(storeId: String) async throws(OpenAI.Failure) -> OpenAI.MemoryStoreResource
            func update(storeId: String, _ request: OpenAIContracts4.Agents.MemoryStores.Request.Update) async throws(OpenAI.Failure) -> OpenAI.MemoryStoreResource
        }
    }
}

extension OpenAIContracts4.Agents.MemoryStores: HTTP.Interface {}

extension OpenAIContracts4.Agents.MemoryStores.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/memory_stores"
        HTTP.Query.form(OpenAIContracts4.Agents.MemoryStores.Request.GetQueryQuery.self)
    }
}

extension OpenAIContracts4.Agents.MemoryStores.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/memory_stores"
        HTTP.Body.json(OpenAIContracts4.Agents.MemoryStores.Request.Create.self)
    }
}

extension OpenAIContracts4.Agents.MemoryStores.GetStoreId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/memory_stores"
        \.storeId
    }
}

extension OpenAIContracts4.Agents.MemoryStores.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/memory_stores"
        \.storeId
        HTTP.Body.json(OpenAIContracts4.Agents.MemoryStores.Request.Update.self)
    }
}

extension OpenAIContracts4.Agents.MemoryStores {
    public enum Request {}
}

extension OpenAIContracts4.Agents.MemoryStores.Request {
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

extension OpenAIContracts4.Agents.MemoryStores.Request {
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

extension OpenAIContracts4.Agents.MemoryStores.Request {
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
