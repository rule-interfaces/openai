public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoChunkingStrategyRequestParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AutoChunkingStrategyRequestParam.TypeValue

        public init() {
            self.type = .auto
        }

        private init(type: OpenAI.AutoChunkingStrategyRequestParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.AutoChunkingStrategyRequestParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AutoChunkingStrategyRequestParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auto
    }
}
