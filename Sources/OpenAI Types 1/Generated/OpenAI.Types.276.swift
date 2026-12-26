public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientToolCallItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.ClientToolCallItem.Object
        public var createdAt: Int64
        public var threadId: String
        public let type: OpenAI.ClientToolCallItem.TypeValue
        public var status: OpenAI.ClientToolCallItem.Status
        public var callId: String
        public var name: String
        public var arguments: String
        public var output: String?

        public init(id: String, createdAt: Int64, threadId: String, status: OpenAI.ClientToolCallItem.Status, callId: String, name: String, arguments: String, output: String? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.threadId = threadId
            self.status = status
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.output = output
            self.object = .chatkitThreadItem
            self.type = .chatkitClientToolCall
        }

        private init(
            id: String,
            object: OpenAI.ClientToolCallItem.Object,
            createdAt: Int64,
            threadId: String,
            type: OpenAI.ClientToolCallItem.TypeValue,
            status: OpenAI.ClientToolCallItem.Status,
            callId: String,
            name: String,
            arguments: String,
            output: String?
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

extension OpenAI.ClientToolCallItem.Object {
    public var description: String { rawValue }
}

extension OpenAI.ClientToolCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ClientToolCallItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension OpenAI.ClientToolCallItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatkitThreadItem = "chatkit.thread_item"
    }
}

extension OpenAI.ClientToolCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatkitClientToolCall = "chatkit.client_tool_call"
    }
}

extension OpenAI.ClientToolCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}
