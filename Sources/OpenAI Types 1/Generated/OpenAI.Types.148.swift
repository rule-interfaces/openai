public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalCustomDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EvalCustomDataSourceConfig.TypeValue
        public var schema: JSON

        public init(schema: JSON) {
            self.schema = schema
            self.type = .custom
        }

        private init(type: OpenAI.EvalCustomDataSourceConfig.TypeValue, schema: JSON) {
            self.type = type
            self.schema = schema
        }
    }
}

extension OpenAI.EvalCustomDataSourceConfig.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EvalCustomDataSourceConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
