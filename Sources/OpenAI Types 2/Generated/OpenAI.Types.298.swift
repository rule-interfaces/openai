public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.TaskItem.Object
        public var createdAt: Int64
        public var threadId: String
        public let type: OpenAI.TaskItem.TypeValue
        public var taskType: OpenAI.TaskItem.TaskType
        public var heading: String?
        public var summary: String?

        public init(id: String, createdAt: Int64, threadId: String, taskType: OpenAI.TaskItem.TaskType, heading: String? = nil, summary: String? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.threadId = threadId
            self.taskType = taskType
            self.heading = heading
            self.summary = summary
            self.object = .chatkitThreadItem
            self.type = .chatkitTask
        }

        private init(
            id: String,
            object: OpenAI.TaskItem.Object,
            createdAt: Int64,
            threadId: String,
            type: OpenAI.TaskItem.TypeValue,
            taskType: OpenAI.TaskItem.TaskType,
            heading: String?,
            summary: String?
        ) {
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

extension OpenAI.TaskItem.Object {
    public var description: String { rawValue }
}

extension OpenAI.TaskItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.TaskItem.TaskType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "thought": .thought
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .thought: "thought"
        case .other(let value): value
        }
    }
}

extension OpenAI.TaskItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatkitThreadItem = "chatkit.thread_item"
    }
}

extension OpenAI.TaskItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatkitTask = "chatkit.task"
    }
}

extension OpenAI.TaskItem {
    public enum TaskType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case thought
        case other(String)
    }
}
