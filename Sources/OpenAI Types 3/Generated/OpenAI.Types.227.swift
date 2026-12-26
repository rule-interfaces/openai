public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetMessageItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.WidgetMessageItem.Object
        public var createdAt: Int64
        public var threadId: String
        public let type: OpenAI.WidgetMessageItem.TypeValue
        public var widget: String

        public init(id: String, createdAt: Int64, threadId: String, widget: String) {
            self.id = id
            self.createdAt = createdAt
            self.threadId = threadId
            self.widget = widget
            self.object = .chatkitThreadItem
            self.type = .chatkitWidget
        }

        private init(id: String, object: OpenAI.WidgetMessageItem.Object, createdAt: Int64, threadId: String, type: OpenAI.WidgetMessageItem.TypeValue, widget: String) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.threadId = threadId
            self.type = type
            self.widget = widget
        }
    }
}

extension OpenAI.WidgetMessageItem.Object {
    public var description: String { rawValue }
}

extension OpenAI.WidgetMessageItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WidgetMessageItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatkitThreadItem = "chatkit.thread_item"
    }
}

extension OpenAI.WidgetMessageItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatkitWidget = "chatkit.widget"
    }
}
