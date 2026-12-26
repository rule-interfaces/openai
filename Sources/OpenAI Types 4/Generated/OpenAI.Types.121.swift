public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticChunkingStrategyResponseParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.StaticChunkingStrategyResponseParam.TypeValue
        public var `static`: OpenAI.StaticChunkingStrategy

        public init(static: OpenAI.StaticChunkingStrategy) {
            self.`static` = `static`
            self.type = .`static`
        }

        private init(type: OpenAI.StaticChunkingStrategyResponseParam.TypeValue, static: OpenAI.StaticChunkingStrategy) {
            self.type = type
            self.`static` = `static`
        }
    }
}

extension OpenAI.StaticChunkingStrategyResponseParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.StaticChunkingStrategyResponseParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `static`
    }
}
