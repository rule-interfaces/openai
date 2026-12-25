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

extension OpenAI.API.Agents.MemoryStores {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notes: Notes.Interface, Sendable {
        public protocol Interface {
            func list(storeId: String, _ query: OpenAI.API.Agents.MemoryStores.Notes.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.MemoryNoteList
            func create(storeId: String, _ request: OpenAI.API.Agents.MemoryStores.Notes.Request.Create) async throws(OpenAI.Failure) -> OpenAI.MemoryNoteResource
            func get(storeId: String, noteId: String) async throws(OpenAI.Failure) -> OpenAI.MemoryNoteResource
            func update(storeId: String, noteId: String, _ request: OpenAI.API.Agents.MemoryStores.Notes.Request.Update) async throws(OpenAI.Failure) -> OpenAI.MemoryNoteResource
            func delete(storeId: String, noteId: String, _ query: OpenAI.API.Agents.MemoryStores.Notes.Request.DeleteQuery) async throws(OpenAI.Failure) -> OpenAI.DeletedMemoryResource
        }
    }
}

extension OpenAI.API.Agents.MemoryStores.Notes: HTTP.Interface {}

extension OpenAI.API.Agents.MemoryStores.Notes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/memory_stores"
        \.storeId
        "notes"
        HTTP.Query.form(OpenAI.API.Agents.MemoryStores.Notes.Request.ListQuery.self)
    }
}

extension OpenAI.API.Agents.MemoryStores.Notes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/memory_stores"
        \.storeId
        "notes"
        HTTP.Body.json(OpenAI.API.Agents.MemoryStores.Notes.Request.Create.self)
    }
}

extension OpenAI.API.Agents.MemoryStores.Notes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/memory_stores"
        \.storeId
        "notes"
        \.noteId
    }
}

extension OpenAI.API.Agents.MemoryStores.Notes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/memory_stores"
        \.storeId
        "notes"
        \.noteId
        HTTP.Body.json(OpenAI.API.Agents.MemoryStores.Notes.Request.Update.self)
    }
}

extension OpenAI.API.Agents.MemoryStores.Notes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/agents/memory_stores"
        \.storeId
        "notes"
        \.noteId
        HTTP.Query.form(OpenAI.API.Agents.MemoryStores.Notes.Request.DeleteQuery.self)
    }
}

extension OpenAI.API.Agents.MemoryStores.Notes {
    public enum Request {}
}

extension OpenAI.API.Agents.MemoryStores.Notes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?

        public init(limit: Int64? = nil, after: String? = nil) {
            self.limit = limit
            self.after = after
        }
    }
}

extension OpenAI.API.Agents.MemoryStores.Notes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var content: String

        public init(path: String, content: String) {
            self.path = path
            self.content = content
        }
    }
}

extension OpenAI.API.Agents.MemoryStores.Notes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var expectedRevision: Int64

        public init(content: String, expectedRevision: Int64) {
            self.content = content
            self.expectedRevision = expectedRevision
        }
    }
}

extension OpenAI.API.Agents.MemoryStores.Notes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var expectedRevision: Int64

        public init(expectedRevision: Int64) {
            self.expectedRevision = expectedRevision
        }
    }
}
