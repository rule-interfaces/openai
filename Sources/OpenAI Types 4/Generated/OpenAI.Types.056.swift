public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum ChunkingStrategyRequestParam: Hashable, Sendable, JSON.Coded {
        indirect case autoChunkingStrategyRequestParam(OpenAI.AutoChunkingStrategyRequestParam)
        indirect case staticChunkingStrategyRequestParam(OpenAI.StaticChunkingStrategyRequestParam)
        case other(JSON)
    }
}

extension OpenAI.ChunkingStrategyRequestParam {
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
