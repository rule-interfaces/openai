public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAIContracts3.VectorStores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FileBatches: FileBatches.Interface, Sendable {
        public protocol Interface {
            var files: OpenAIContracts3.VectorStores.FileBatches.Files { get }
            func create(vectorStoreId: String, _ request: OpenAIContracts3.VectorStores.FileBatches.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileBatchObject
            func get(vectorStoreId: String, batchId: String) async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileBatchObject
            func cancel(vectorStoreId: String, batchId: String) async throws(OpenAI.Failure) -> OpenAI.VectorStoreFileBatchObject
        }
    }
}

extension OpenAIContracts3.VectorStores.FileBatches: HTTP.Interface {}

extension OpenAIContracts3.VectorStores.FileBatches.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector_stores"
        \.vectorStoreId
        "file_batches"
        HTTP.Body.json(OpenAIContracts3.VectorStores.FileBatches.Request.Create.self)
    }
}

extension OpenAIContracts3.VectorStores.FileBatches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vector_stores"
        \.vectorStoreId
        "file_batches"
        \.batchId
    }
}

extension OpenAIContracts3.VectorStores.FileBatches.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector_stores"
        \.vectorStoreId
        "file_batches"
        \.batchId
        "cancel"
    }
}

extension OpenAIContracts3.VectorStores.FileBatches {
    public enum Request {}
}

extension OpenAIContracts3.VectorStores.FileBatches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?
        public var files: [OpenAI.CreateVectorStoreFileRequest]?
        public var chunkingStrategy: OpenAI.ChunkingStrategyRequestParam?
        public var attributes: [String: OpenAIContracts3.VectorStores.FileBatches.Request.Create.Attributes]?

        public init(
            fileIds: [String]? = nil,
            files: [OpenAI.CreateVectorStoreFileRequest]? = nil,
            chunkingStrategy: OpenAI.ChunkingStrategyRequestParam? = nil,
            attributes: [String: OpenAIContracts3.VectorStores.FileBatches.Request.Create.Attributes]? = nil
        ) {
            self.fileIds = fileIds
            self.files = files
            self.chunkingStrategy = chunkingStrategy
            self.attributes = attributes
        }
    }
}

extension OpenAIContracts3.VectorStores.FileBatches.Request.Create.Attributes {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.VectorStores.FileBatches.Request.Create {
    public enum Attributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
