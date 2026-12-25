public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var threadId: String
        public var type: String
        public var taskType: OpenAI.TaskItem.TaskType
        public var heading: String?
        public var summary: String?

        public init(id: String, object: String, createdAt: Int64, threadId: String, type: String, taskType: OpenAI.TaskItem.TaskType, heading: String? = nil, summary: String? = nil) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.threadId = threadId
            self.type = type
            self.taskType = taskType
            self.heading = heading
            self.summary = summary
        }
    }
}

extension OpenAI.TaskItem {
    public enum TaskType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case custom
        case thought
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "custom": .custom
                case "thought": .thought
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .custom: "custom"
            case .thought: "thought"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskGroupItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var threadId: String
        public var type: String
        public var tasks: [OpenAI.TaskGroupTask]

        public init(id: String, object: String, createdAt: Int64, threadId: String, type: String, tasks: [OpenAI.TaskGroupTask]) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.threadId = threadId
            self.type = type
            self.tasks = tasks
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputUserMessage: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var content: OpenAI.DecisionInputContent
        public var type: String?

        public init(role: String, content: OpenAI.DecisionInputContent, type: String? = nil) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}
