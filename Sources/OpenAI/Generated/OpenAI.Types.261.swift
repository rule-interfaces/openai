public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalCustomDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var schema: JSON

        public init(type: String, schema: JSON) {
            self.type = type
            self.schema = schema
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalLogsDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var schema: JSON
        public var metadata: [String: String]?

        public init(type: String, schema: JSON, metadata: [String: String]? = nil) {
            self.type = type
            self.schema = schema
            self.metadata = metadata
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalStoredCompletionsDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var schema: JSON
        public var metadata: [String: String]?

        public init(type: String, schema: JSON, metadata: [String: String]? = nil) {
            self.type = type
            self.schema = schema
            self.metadata = metadata
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalGraderLabelModel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var model: String
        public var input: [OpenAI.EvalItem]
        public var labels: [String]
        public var passingLabels: [String]

        public init(type: String, name: String, model: String, input: [OpenAI.EvalItem], labels: [String], passingLabels: [String]) {
            self.type = type
            self.name = name
            self.model = model
            self.input = input
            self.labels = labels
            self.passingLabels = passingLabels
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraderLabelModel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var model: String
        public var input: [OpenAI.EvalItem]
        public var labels: [String]
        public var passingLabels: [String]

        public init(type: String, name: String, model: String, input: [OpenAI.EvalItem], labels: [String], passingLabels: [String]) {
            self.type = type
            self.name = name
            self.model = model
            self.input = input
            self.labels = labels
            self.passingLabels = passingLabels
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningCheckpointPermission: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var projectId: String
        public var object: String

        public init(id: String, createdAt: Int64, projectId: String, object: String) {
            self.id = id
            self.createdAt = createdAt
            self.projectId = projectId
            self.object = object
        }
    }
}
