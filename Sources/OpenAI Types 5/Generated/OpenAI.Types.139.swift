public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantMessageItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.AssistantMessageItem.Object
        public var createdAt: Int64
        public var threadId: String
        public let type: OpenAI.AssistantMessageItem.TypeValue
        public var content: [OpenAI.ResponseOutputText]

        public init(id: String, createdAt: Int64, threadId: String, content: [OpenAI.ResponseOutputText]) {
            self.id = id
            self.createdAt = createdAt
            self.threadId = threadId
            self.content = content
            self.object = .chatkitThreadItem
            self.type = .chatkitAssistantMessage
        }

        private init(id: String, object: OpenAI.AssistantMessageItem.Object, createdAt: Int64, threadId: String, type: OpenAI.AssistantMessageItem.TypeValue, content: [OpenAI.ResponseOutputText]) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.threadId = threadId
            self.type = type
            self.content = content
        }
    }
}

extension OpenAI.AssistantMessageItem.Object {
    public var description: String { rawValue }
}

extension OpenAI.AssistantMessageItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AssistantMessageItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatkitThreadItem = "chatkit.thread_item"
    }
}

extension OpenAI.AssistantMessageItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatkitAssistantMessage = "chatkit.assistant_message"
    }
}
