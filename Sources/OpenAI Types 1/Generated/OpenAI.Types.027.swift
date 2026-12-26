public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalLogsDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CreateEvalLogsDataSourceConfig.TypeValue
        public var metadata: JSON?

        public init(metadata: JSON? = nil) {
            self.metadata = metadata
            self.type = .logs
        }

        private init(type: OpenAI.CreateEvalLogsDataSourceConfig.TypeValue, metadata: JSON?) {
            self.type = type
            self.metadata = metadata
        }
    }
}

extension OpenAI.CreateEvalLogsDataSourceConfig.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CreateEvalLogsDataSourceConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logs
    }
}
