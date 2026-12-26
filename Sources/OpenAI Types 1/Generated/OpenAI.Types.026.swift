public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalCustomDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateEvalCustomDataSourceConfig.TypeValue
        public var itemSchema: JSON
        public var includeSampleSchema: Bool?

        public init(itemSchema: JSON, includeSampleSchema: Bool? = nil) {
            self.itemSchema = itemSchema
            self.includeSampleSchema = includeSampleSchema
            self.type = .custom
        }

        private init(type: OpenAI.CreateEvalCustomDataSourceConfig.TypeValue, itemSchema: JSON, includeSampleSchema: Bool?) {
            self.type = type
            self.itemSchema = itemSchema
            self.includeSampleSchema = includeSampleSchema
        }
    }
}

extension OpenAI.CreateEvalCustomDataSourceConfig.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateEvalCustomDataSourceConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
