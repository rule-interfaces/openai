public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Threads: Threads.Interface, Sendable {
        public protocol Interface {
            var runs: OpenAI.API.Threads.Runs { get }
            var messages: OpenAI.API.Threads.Messages { get }
            func create(_ request: OpenAI.API.Threads.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ThreadObject
            func get(threadId: String) async throws(OpenAI.Failure) -> OpenAI.ThreadObject
            func update(threadId: String, _ request: OpenAI.API.Threads.Request.Update) async throws(OpenAI.Failure) -> OpenAI.ThreadObject
            func delete(threadId: String) async throws(OpenAI.Failure) -> OpenAI.DeleteThreadResponse
        }
    }
}

extension OpenAI.API.Threads: HTTP.Interface {}

extension OpenAI.API.Threads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/threads"
        HTTP.Body.json(OpenAI.API.Threads.Request.Create.self)
    }
}

extension OpenAI.API.Threads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/threads"
        \.threadId
    }
}

extension OpenAI.API.Threads.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/threads"
        \.threadId
        HTTP.Body.json(OpenAI.API.Threads.Request.Update.self)
    }
}

extension OpenAI.API.Threads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/threads"
        \.threadId
    }
}

extension OpenAI.API.Threads {
    public enum Request {}
}

extension OpenAI.API.Threads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [OpenAI.CreateMessageRequest]?
        public var toolResources: OpenAI.API.Threads.Request.Create.ToolResources?
        public var metadata: [String: String]?

        public init(messages: [OpenAI.CreateMessageRequest]? = nil, toolResources: OpenAI.API.Threads.Request.Create.ToolResources? = nil, metadata: [String: String]? = nil) {
            self.messages = messages
            self.toolResources = toolResources
            self.metadata = metadata
        }
    }
}

extension OpenAI.API.Threads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var toolResources: OpenAI.API.Threads.Request.Update.ToolResources?
        public var metadata: [String: String]?

        public init(toolResources: OpenAI.API.Threads.Request.Update.ToolResources? = nil, metadata: [String: String]? = nil) {
            self.toolResources = toolResources
            self.metadata = metadata
        }
    }
}

extension OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.ObjectValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Static: Hashable, Sendable, JSON.Coded {
        public var maxChunkSizeTokens: Int64
        public var chunkOverlapTokens: Int64

        public init(maxChunkSizeTokens: Int64, chunkOverlapTokens: Int64) {
            self.maxChunkSizeTokens = maxChunkSizeTokens
            self.chunkOverlapTokens = chunkOverlapTokens
        }
    }
}

extension OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var `static`: OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.ObjectValue.Static

        public init(type: String, static: OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.ObjectValue.Static) {
            self.type = type
            self.`static` = `static`
        }
    }
}

extension OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores {
    public enum ChunkingStrategy: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.Object)
        indirect case objectValue(OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.ObjectValue)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("static") {
                        return .objectValue(try OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.ObjectValue.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("auto") {
                        return .object(try OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.Object.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.Object.coder.json(value)
                    case .objectValue(let value): try OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.ObjectValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Threads.Request.Create.ToolResources.FileSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStores: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?
        public var chunkingStrategy: OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy?
        public var metadata: [String: String]?

        public init(fileIds: [String]? = nil, chunkingStrategy: OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy? = nil, metadata: [String: String]? = nil) {
            self.fileIds = fileIds
            self.chunkingStrategy = chunkingStrategy
            self.metadata = metadata
        }
    }
}

extension OpenAI.API.Threads.Request.Create.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?

        public init(fileIds: [String]? = nil) {
            self.fileIds = fileIds
        }
    }
}

extension OpenAI.API.Threads.Request.Create.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var vectorStoreIds: [String]?
        public var vectorStores: [OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores]?

        public init(vectorStoreIds: [String]? = nil, vectorStores: [OpenAI.API.Threads.Request.Create.ToolResources.FileSearch.VectorStores]? = nil) {
            self.vectorStoreIds = vectorStoreIds
            self.vectorStores = vectorStores
        }
    }
}

extension OpenAI.API.Threads.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResources: Hashable, Sendable, JSON.Coded {
        public var codeInterpreter: OpenAI.API.Threads.Request.Create.ToolResources.CodeInterpreter?
        public var fileSearch: OpenAI.API.Threads.Request.Create.ToolResources.FileSearch?

        public init(codeInterpreter: OpenAI.API.Threads.Request.Create.ToolResources.CodeInterpreter? = nil, fileSearch: OpenAI.API.Threads.Request.Create.ToolResources.FileSearch? = nil) {
            self.codeInterpreter = codeInterpreter
            self.fileSearch = fileSearch
        }
    }
}

extension OpenAI.API.Threads.Request.Update.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?

        public init(fileIds: [String]? = nil) {
            self.fileIds = fileIds
        }
    }
}

extension OpenAI.API.Threads.Request.Update.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var vectorStoreIds: [String]?

        public init(vectorStoreIds: [String]? = nil) {
            self.vectorStoreIds = vectorStoreIds
        }
    }
}

extension OpenAI.API.Threads.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResources: Hashable, Sendable, JSON.Coded {
        public var codeInterpreter: OpenAI.API.Threads.Request.Update.ToolResources.CodeInterpreter?
        public var fileSearch: OpenAI.API.Threads.Request.Update.ToolResources.FileSearch?

        public init(codeInterpreter: OpenAI.API.Threads.Request.Update.ToolResources.CodeInterpreter? = nil, fileSearch: OpenAI.API.Threads.Request.Update.ToolResources.FileSearch? = nil) {
            self.codeInterpreter = codeInterpreter
            self.fileSearch = fileSearch
        }
    }
}
