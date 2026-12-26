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
public import OpenAI_Types_3

extension OpenAIContracts2.Containers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var content: OpenAIContracts2.Containers.Files.Content { get }
            func list(containerId: String, _ query: OpenAIContracts2.Containers.Files.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ContainerFileListResource
            func create(containerId: String, _ request: OpenAIContracts2.Containers.Files.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ContainerFileResource
            func get(containerId: String, fileId: String) async throws(OpenAI.Failure) -> OpenAI.ContainerFileResource
            func delete(containerId: String, fileId: String) async throws(OpenAI.Failure) -> OpenAIContracts2.Containers.Files.Reply.Delete
        }
    }
}

extension OpenAIContracts2.Containers.Files: HTTP.Interface {}

extension OpenAIContracts2.Containers.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/containers"
        \.containerId
        "files"
        HTTP.Query.form(OpenAIContracts2.Containers.Files.Request.ListQuery.self)
    }
}

extension OpenAIContracts2.Containers.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/containers"
        \.containerId
        "files"
        HTTP.Body.json(OpenAIContracts2.Containers.Files.Request.Create.self)
    }
}

extension OpenAIContracts2.Containers.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/containers"
        \.containerId
        "files"
        \.fileId
    }
}

extension OpenAIContracts2.Containers.Files.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/containers"
        \.containerId
        "files"
        \.fileId
    }
}

extension OpenAIContracts2.Containers.Files {
    public enum Request {}
}

extension OpenAIContracts2.Containers.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts2.Containers.Files.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAIContracts2.Containers.Files.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAIContracts2.Containers.Files.Request {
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

extension OpenAIContracts2.Containers.Files {
    public enum Reply {}
}

extension OpenAIContracts2.Containers.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let object: OpenAIContracts2.Containers.Files.Reply.Delete.Object
        public var deleted: Bool
        public var id: String

        public init(deleted: Bool, id: String) {
            self.deleted = deleted
            self.id = id
            self.object = .containerFileDeleted
        }

        private init(object: OpenAIContracts2.Containers.Files.Reply.Delete.Object, deleted: Bool, id: String) {
            self.object = object
            self.deleted = deleted
            self.id = id
        }
    }
}

extension OpenAIContracts2.Containers.Files.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Containers.Files.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts2.Containers.Files.Reply.Delete.Object {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Containers.Files.Reply.Delete {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerFileDeleted = "container.file.deleted"
    }
}
