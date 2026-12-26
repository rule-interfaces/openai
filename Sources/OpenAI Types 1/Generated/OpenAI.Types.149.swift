public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalLogsDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EvalLogsDataSourceConfig.TypeValue
        public var schema: JSON
        public var metadata: [String: String]?

        public init(schema: JSON, metadata: [String: String]? = nil) {
            self.schema = schema
            self.metadata = metadata
            self.type = .logs
        }

        private init(type: OpenAI.EvalLogsDataSourceConfig.TypeValue, schema: JSON, metadata: [String: String]?) {
            self.type = type
            self.schema = schema
            self.metadata = metadata
        }
    }
}

extension OpenAI.EvalLogsDataSourceConfig.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EvalLogsDataSourceConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logs
    }
}
