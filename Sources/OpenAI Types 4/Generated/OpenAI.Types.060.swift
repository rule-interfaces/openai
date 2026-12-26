public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticChunkingStrategyRequestParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.StaticChunkingStrategyRequestParam.TypeValue
        public var `static`: OpenAI.StaticChunkingStrategy

        public init(static: OpenAI.StaticChunkingStrategy) {
            self.`static` = `static`
            self.type = .`static`
        }

        private init(type: OpenAI.StaticChunkingStrategyRequestParam.TypeValue, static: OpenAI.StaticChunkingStrategy) {
            self.type = type
            self.`static` = `static`
        }
    }
}

extension OpenAI.StaticChunkingStrategyRequestParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.StaticChunkingStrategyRequestParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `static`
    }
}
