public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskGroupItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.TaskGroupItem.Object
        public var createdAt: Int64
        public var threadId: String
        public let type: OpenAI.TaskGroupItem.TypeValue
        public var tasks: [OpenAI.TaskGroupTask]

        public init(id: String, createdAt: Int64, threadId: String, tasks: [OpenAI.TaskGroupTask]) {
            self.id = id
            self.createdAt = createdAt
            self.threadId = threadId
            self.tasks = tasks
            self.object = .chatkitThreadItem
            self.type = .chatkitTaskGroup
        }

        private init(id: String, object: OpenAI.TaskGroupItem.Object, createdAt: Int64, threadId: String, type: OpenAI.TaskGroupItem.TypeValue, tasks: [OpenAI.TaskGroupTask]) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.threadId = threadId
            self.type = type
            self.tasks = tasks
        }
    }
}

extension OpenAI.TaskGroupItem.Object {
    public var description: String { rawValue }
}

extension OpenAI.TaskGroupItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.TaskGroupItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatkitThreadItem = "chatkit.thread_item"
    }
}

extension OpenAI.TaskGroupItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatkitTaskGroup = "chatkit.task_group"
    }
}
