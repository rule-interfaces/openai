public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreFileObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var usageBytes: Int64
        public var createdAt: Int64
        public var vectorStoreId: String
        public var status: OpenAI.VectorStoreFileObject.Status
        public var lastError: OpenAI.VectorStoreFileObject.LastError?
        public var chunkingStrategy: OpenAI.VectorStoreFileObject.ChunkingStrategy?
        public var attributes: [String: OpenAI.VectorStoreFileObject.Attributes]?

        public init(
            id: String,
            object: String,
            usageBytes: Int64,
            createdAt: Int64,
            vectorStoreId: String,
            status: OpenAI.VectorStoreFileObject.Status,
            lastError: OpenAI.VectorStoreFileObject.LastError? = nil,
            chunkingStrategy: OpenAI.VectorStoreFileObject.ChunkingStrategy? = nil,
            attributes: [String: OpenAI.VectorStoreFileObject.Attributes]? = nil
        ) {
            self.id = id
            self.object = object
            self.usageBytes = usageBytes
            self.createdAt = createdAt
            self.vectorStoreId = vectorStoreId
            self.status = status
            self.lastError = lastError
            self.chunkingStrategy = chunkingStrategy
            self.attributes = attributes
        }
    }
}

extension OpenAI.VectorStoreFileObject.LastError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case serverError
        case unsupportedFile
        case invalidFile
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "server_error": .serverError
                case "unsupported_file": .unsupportedFile
                case "invalid_file": .invalidFile
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .serverError: "server_error"
            case .unsupportedFile: "unsupported_file"
            case .invalidFile: "invalid_file"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.VectorStoreFileObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case cancelled
        case failed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                case "cancelled": .cancelled
                case "failed": .failed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .cancelled: "cancelled"
            case .failed: "failed"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.VectorStoreFileObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastError: Hashable, Sendable, JSON.Coded {
        public var code: OpenAI.VectorStoreFileObject.LastError.Code
        public var message: String

        public init(code: OpenAI.VectorStoreFileObject.LastError.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI.VectorStoreFileObject {
    public enum ChunkingStrategy: Hashable, Sendable, JSON.Coded {
        indirect case staticChunkingStrategyResponseParam(OpenAI.StaticChunkingStrategyResponseParam)
        indirect case otherChunkingStrategyResponseParam(OpenAI.OtherChunkingStrategyResponseParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("static") { return .staticChunkingStrategyResponseParam(try OpenAI.StaticChunkingStrategyResponseParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("other") { return .otherChunkingStrategyResponseParam(try OpenAI.OtherChunkingStrategyResponseParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .staticChunkingStrategyResponseParam(let value): try OpenAI.StaticChunkingStrategyResponseParam.coder.json(value)
                    case .otherChunkingStrategyResponseParam(let value): try OpenAI.OtherChunkingStrategyResponseParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.VectorStoreFileObject {
    public enum Attributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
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
}
