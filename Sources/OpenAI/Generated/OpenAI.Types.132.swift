public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateVectorStoreFileRequest: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var chunkingStrategy: OpenAI.ChunkingStrategyRequestParam?
        public var attributes: [String: OpenAI.CreateVectorStoreFileRequest.Attributes]?

        public init(fileId: String, chunkingStrategy: OpenAI.ChunkingStrategyRequestParam? = nil, attributes: [String: OpenAI.CreateVectorStoreFileRequest.Attributes]? = nil) {
            self.fileId = fileId
            self.chunkingStrategy = chunkingStrategy
            self.attributes = attributes
        }
    }
}

extension OpenAI.CreateVectorStoreFileRequest {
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

extension OpenAI {
    public enum ChunkingStrategyRequestParam: Hashable, Sendable, JSON.Coded {
        indirect case autoChunkingStrategyRequestParam(OpenAI.AutoChunkingStrategyRequestParam)
        indirect case staticChunkingStrategyRequestParam(OpenAI.StaticChunkingStrategyRequestParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("static") { return .staticChunkingStrategyRequestParam(try OpenAI.StaticChunkingStrategyRequestParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("auto") { return .autoChunkingStrategyRequestParam(try OpenAI.AutoChunkingStrategyRequestParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .autoChunkingStrategyRequestParam(let value): try OpenAI.AutoChunkingStrategyRequestParam.coder.json(value)
                    case .staticChunkingStrategyRequestParam(let value): try OpenAI.StaticChunkingStrategyRequestParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
