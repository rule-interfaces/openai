public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThreadRequest: Hashable, Sendable, JSON.Coded {
        public var messages: [OpenAI.CreateMessageRequest]?
        public var toolResources: OpenAI.CreateThreadRequest.ToolResources?
        public var metadata: [String: String]?

        public init(messages: [OpenAI.CreateMessageRequest]? = nil, toolResources: OpenAI.CreateThreadRequest.ToolResources? = nil, metadata: [String: String]? = nil) {
            self.messages = messages
            self.toolResources = toolResources
            self.metadata = metadata
        }
    }
}

extension OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.AutoChunkingStrategy.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.AutoChunkingStrategy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auto
    }
}

extension OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `static`
    }
}

extension OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy {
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

extension OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("static") {
                    return .staticChunkingStrategy(try OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("auto") {
                    return .autoChunkingStrategy(try OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.AutoChunkingStrategy.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .autoChunkingStrategy(let value): try OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.AutoChunkingStrategy.coder.json(value)
                case .staticChunkingStrategy(let value): try OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoChunkingStrategy: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.AutoChunkingStrategy.TypeValue

        public init() {
            self.type = .auto
        }

        private init(type: OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.AutoChunkingStrategy.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticChunkingStrategy: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.TypeValue
        public var `static`: OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.Static

        public init(static: OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.Static) {
            self.`static` = `static`
            self.type = .`static`
        }

        private init(
            type: OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.TypeValue,
            static: OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy.Static
        ) {
            self.type = type
            self.`static` = `static`
        }
    }
}

extension OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores {
    public enum ChunkingStrategy: Hashable, Sendable, JSON.Coded {
        indirect case autoChunkingStrategy(OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.AutoChunkingStrategy)
        indirect case staticChunkingStrategy(OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy.StaticChunkingStrategy)
        case other(JSON)
    }
}

extension OpenAI.CreateThreadRequest.ToolResources.FileSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStores: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?
        public var chunkingStrategy: OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy?
        public var metadata: [String: String]?

        public init(fileIds: [String]? = nil, chunkingStrategy: OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores.ChunkingStrategy? = nil, metadata: [String: String]? = nil) {
            self.fileIds = fileIds
            self.chunkingStrategy = chunkingStrategy
            self.metadata = metadata
        }
    }
}

extension OpenAI.CreateThreadRequest.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreter: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?

        public init(fileIds: [String]? = nil) {
            self.fileIds = fileIds
        }
    }
}

extension OpenAI.CreateThreadRequest.ToolResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var vectorStoreIds: [String]?
        public var vectorStores: [OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores]?

        public init(vectorStoreIds: [String]? = nil, vectorStores: [OpenAI.CreateThreadRequest.ToolResources.FileSearch.VectorStores]? = nil) {
            self.vectorStoreIds = vectorStoreIds
            self.vectorStores = vectorStores
        }
    }
}

extension OpenAI.CreateThreadRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResources: Hashable, Sendable, JSON.Coded {
        public var codeInterpreter: OpenAI.CreateThreadRequest.ToolResources.CodeInterpreter?
        public var fileSearch: OpenAI.CreateThreadRequest.ToolResources.FileSearch?

        public init(codeInterpreter: OpenAI.CreateThreadRequest.ToolResources.CodeInterpreter? = nil, fileSearch: OpenAI.CreateThreadRequest.ToolResources.FileSearch? = nil) {
            self.codeInterpreter = codeInterpreter
            self.fileSearch = fileSearch
        }
    }
}
