public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetMessageItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var threadId: String
        public var type: String
        public var widget: String

        public init(id: String, object: String, createdAt: Int64, threadId: String, type: String, widget: String) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.threadId = threadId
            self.type = type
            self.widget = widget
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientToolCallItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var threadId: String
        public var type: String
        public var status: OpenAI.ClientToolCallItem.Status
        public var callId: String
        public var name: String
        public var arguments: String
        public var output: String?

        public init(
            id: String,
            object: String,
            createdAt: Int64,
            threadId: String,
            type: String,
            status: OpenAI.ClientToolCallItem.Status,
            callId: String,
            name: String,
            arguments: String,
            output: String? = nil
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.threadId = threadId
            self.type = type
            self.status = status
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.output = output
        }
    }
}

extension OpenAI.ClientToolCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case inProgress
        case completed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "in_progress": .inProgress
                case "completed": .completed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .inProgress: "in_progress"
            case .completed: "completed"
            case .other(let value): value
            }
        }
    }
}
