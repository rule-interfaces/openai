public import HTTP
import HTTP_Router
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

extension OpenAIContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Threads: Threads.Interface, Sendable {
        public protocol Interface {
            var runs: OpenAIContracts3.Threads.Runs { get }
            var messages: OpenAIContracts3.Threads.Messages { get }
            func create(_ request: OpenAIContracts3.Threads.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ThreadObject
            func get(threadId: String) async throws(OpenAI.Failure) -> OpenAI.ThreadObject
            func update(threadId: String, _ request: OpenAIContracts3.Threads.Request.Update) async throws(OpenAI.Failure) -> OpenAI.ThreadObject
            func delete(threadId: String) async throws(OpenAI.Failure) -> OpenAI.DeleteThreadResponse
        }
    }
}

extension OpenAIContracts3.Threads: HTTP.Interface {}

extension OpenAIContracts3.Threads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/threads"
        HTTP.Body.json(OpenAIContracts3.Threads.Request.Create.self)
    }
}

extension OpenAIContracts3.Threads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/threads"
        \.threadId
    }
}

extension OpenAIContracts3.Threads.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v1/threads/runs")
        "v1/threads"
        \.threadId
        HTTP.Body.json(OpenAIContracts3.Threads.Request.Update.self)
    }
}

extension OpenAIContracts3.Threads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/threads"
        \.threadId
    }
}

extension OpenAIContracts3.Threads {
    public enum Request {}
}

extension OpenAIContracts3.Threads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [OpenAI.CreateMessageRequest]?
        public var toolResources: OpenAIContracts3.Threads.Request.Create.ToolResources?
        public var metadata: [String: String]?

        public init(messages: [OpenAI.CreateMessageRequest]? = nil, toolResources: OpenAIContracts3.Threads.Request.Create.ToolResources? = nil, metadata: [String: String]? = nil) {
            self.messages = messages
            self.toolResources = toolResources
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts3.Threads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var toolResources: OpenAIContracts3.Threads.Request.Update.ToolResources?
        public var metadata: [String: String]?

        public init(toolResources: OpenAIContracts3.Threads.Request.Update.ToolResources? = nil, metadata: [String: String]? = nil) {
            self.toolResources = toolResources
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.AutoChunkingStrategy.TypeValue {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.AutoChunkingStrategy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auto
    }
}

extension OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.TypeValue {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `static`
    }
}

extension OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy {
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

extension OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("static") {
                    return .staticChunkingStrategy(try OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("auto") {
                    return .autoChunkingStrategy(try OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.AutoChunkingStrategy.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .autoChunkingStrategy(let value): try OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.AutoChunkingStrategy.coder.json(value)
                case .staticChunkingStrategy(let value): try OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoChunkingStrategy: Hashable, Sendable, JSON.Coded {
        public let type: OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.AutoChunkingStrategy.TypeValue

        public init() {
            self.type = .auto
        }

        private init(type: OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.AutoChunkingStrategy.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticChunkingStrategy: Hashable, Sendable, JSON.Coded {
        public let type: OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.TypeValue
        public var `static`: OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.Static

        public init(static: OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.Static) {
            self.`static` = `static`
            self.type = .`static`
        }

        private init(
            type: OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.TypeValue,
            static: OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.Static
        ) {
            self.type = type
            self.`static` = `static`
        }
    }
}

extension OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores {
    public enum ChunkingStrategy: Hashable, Sendable, JSON.Coded {
        indirect case autoChunkingStrategy(OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.AutoChunkingStrategy)
        indirect case staticChunkingStrategy(OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy)
        case other(JSON)
    }
}

extension OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStores: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?
        public var chunkingStrategy: OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy?
        public var metadata: [String: String]?

        public init(
            fileIds: [String]? = nil,
            chunkingStrategy: OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores.ChunkingStrategy? = nil,
            metadata: [String: String]? = nil
        ) {
            self.fileIds = fileIds
            self.chunkingStrategy = chunkingStrategy
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts3.Threads.Request.Create.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?

        public init(fileIds: [String]? = nil) {
            self.fileIds = fileIds
        }
    }
}

extension OpenAIContracts3.Threads.Request.Create.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var vectorStoreIds: [String]?
        public var vectorStores: [OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores]?

        public init(vectorStoreIds: [String]? = nil, vectorStores: [OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch.VectorStores]? = nil) {
            self.vectorStoreIds = vectorStoreIds
            self.vectorStores = vectorStores
        }
    }
}

extension OpenAIContracts3.Threads.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResources: Hashable, Sendable, JSON.Coded {
        public var codeInterpreter: OpenAIContracts3.Threads.Request.Create.ToolResources.CodeInterpreter?
        public var fileSearch: OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch?

        public init(
            codeInterpreter: OpenAIContracts3.Threads.Request.Create.ToolResources.CodeInterpreter? = nil,
            fileSearch: OpenAIContracts3.Threads.Request.Create.ToolResources.FileSearch? = nil
        ) {
            self.codeInterpreter = codeInterpreter
            self.fileSearch = fileSearch
        }
    }
}

extension OpenAIContracts3.Threads.Request.Update.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?

        public init(fileIds: [String]? = nil) {
            self.fileIds = fileIds
        }
    }
}

extension OpenAIContracts3.Threads.Request.Update.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var vectorStoreIds: [String]?

        public init(vectorStoreIds: [String]? = nil) {
            self.vectorStoreIds = vectorStoreIds
        }
    }
}

extension OpenAIContracts3.Threads.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResources: Hashable, Sendable, JSON.Coded {
        public var codeInterpreter: OpenAIContracts3.Threads.Request.Update.ToolResources.CodeInterpreter?
        public var fileSearch: OpenAIContracts3.Threads.Request.Update.ToolResources.FileSearch?

        public init(
            codeInterpreter: OpenAIContracts3.Threads.Request.Update.ToolResources.CodeInterpreter? = nil,
            fileSearch: OpenAIContracts3.Threads.Request.Update.ToolResources.FileSearch? = nil
        ) {
            self.codeInterpreter = codeInterpreter
            self.fileSearch = fileSearch
        }
    }
}
