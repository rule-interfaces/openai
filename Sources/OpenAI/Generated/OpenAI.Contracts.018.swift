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

extension OpenAI.API.Containers {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var content: OpenAI.API.Containers.Files.Content { get }
            func list(containerId: String, _ query: OpenAI.API.Containers.Files.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ContainerFileListResource
            func create(containerId: String, _ request: OpenAI.API.Containers.Files.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ContainerFileResource
            func get(containerId: String, fileId: String) async throws(OpenAI.Failure) -> OpenAI.ContainerFileResource
            func delete(containerId: String, fileId: String) async throws(OpenAI.Failure) -> OpenAI.API.Containers.Files.Reply.Delete
        }
    }
}

extension OpenAI.API.Containers.Files: HTTP.Interface {}

extension OpenAI.API.Containers.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/containers"
        \.containerId
        "files"
        HTTP.Query.form(OpenAI.API.Containers.Files.Request.ListQuery.self)
    }
}

extension OpenAI.API.Containers.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/containers"
        \.containerId
        "files"
        HTTP.Body.json(OpenAI.API.Containers.Files.Request.Create.self)
    }
}

extension OpenAI.API.Containers.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/containers"
        \.containerId
        "files"
        \.fileId
    }
}

extension OpenAI.API.Containers.Files.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/containers"
        \.containerId
        "files"
        \.fileId
    }
}

extension OpenAI.API.Containers.Files {
    public enum Request {}
}

extension OpenAI.API.Containers.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Containers.Files.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Containers.Files.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAI.API.Containers.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fileId: String?
        public var file: String?

        public init(fileId: String? = nil, file: String? = nil) {
            self.fileId = fileId
            self.file = file
        }
    }
}

extension OpenAI.API.Containers.Files {
    public enum Reply {}
}

extension OpenAI.API.Containers.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var deleted: Bool
        public var id: String

        public init(object: String, deleted: Bool, id: String) {
            self.object = object
            self.deleted = deleted
            self.id = id
        }
    }
}

extension OpenAI.API.Containers.Files.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
