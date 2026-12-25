public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalList: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.Eval]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(object: String, data: [OpenAI.Eval], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalCustomDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var itemSchema: JSON
        public var includeSampleSchema: Bool?

        public init(type: String, itemSchema: JSON, includeSampleSchema: Bool? = nil) {
            self.type = type
            self.itemSchema = itemSchema
            self.includeSampleSchema = includeSampleSchema
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalLogsDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var metadata: JSON?

        public init(type: String, metadata: JSON? = nil) {
            self.type = type
            self.metadata = metadata
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalStoredCompletionsDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var metadata: JSON?

        public init(type: String, metadata: JSON? = nil) {
            self.type = type
            self.metadata = metadata
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalLabelModelGrader: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var model: String
        public var input: [OpenAI.CreateEvalItem]
        public var labels: [String]
        public var passingLabels: [String]

        public init(type: String, name: String, model: String, input: [OpenAI.CreateEvalItem], labels: [String], passingLabels: [String]) {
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
    public struct EvalGraderStringCheck: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var input: String
        public var reference: String
        public var operation: OpenAI.EvalGraderStringCheck.Operation

        public init(type: String, name: String, input: String, reference: String, operation: OpenAI.EvalGraderStringCheck.Operation) {
            self.type = type
            self.name = name
            self.input = input
            self.reference = reference
            self.operation = operation
        }
    }
}

extension OpenAI.EvalGraderStringCheck {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case eq
        case ne
        case like
        case ilike
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "eq": .eq
                case "ne": .ne
                case "like": .like
                case "ilike": .ilike
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .eq: "eq"
            case .ne: "ne"
            case .like: "like"
            case .ilike: "ilike"
            case .other(let value): value
            }
        }
    }
}
