public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtherChunkingStrategyResponseParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.OtherChunkingStrategyResponseParam.TypeValue

        public init() {
            self.type = .other
        }

        private init(type: OpenAI.OtherChunkingStrategyResponseParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.OtherChunkingStrategyResponseParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.OtherChunkingStrategyResponseParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case other
    }
}
