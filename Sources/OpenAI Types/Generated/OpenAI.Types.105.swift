public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    public enum ThreadItem: Hashable, Sendable, JSON.Coded {
        indirect case userMessageItem(OpenAI.UserMessageItem)
        indirect case assistantMessageItem(OpenAI.AssistantMessageItem)
        indirect case widgetMessageItem(OpenAI.WidgetMessageItem)
        indirect case clientToolCallItem(OpenAI.ClientToolCallItem)
        indirect case taskItem(OpenAI.TaskItem)
        indirect case taskGroupItem(OpenAI.TaskGroupItem)
        case other(JSON)
    }
}

extension OpenAI.ThreadItem {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("chatkit.thread_item") && json["type"] == .string("chatkit.client_tool_call") {
                    return .clientToolCallItem(try OpenAI.ClientToolCallItem.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("chatkit.thread_item") && json["type"] == .string("chatkit.user_message") {
                    return .userMessageItem(try OpenAI.UserMessageItem.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("chatkit.thread_item") && json["type"] == .string("chatkit.assistant_message") {
                    return .assistantMessageItem(try OpenAI.AssistantMessageItem.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("chatkit.thread_item") && json["type"] == .string("chatkit.widget") {
                    return .widgetMessageItem(try OpenAI.WidgetMessageItem.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("chatkit.thread_item") && json["type"] == .string("chatkit.task") { return .taskItem(try OpenAI.TaskItem.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("chatkit.thread_item") && json["type"] == .string("chatkit.task_group") {
                    return .taskGroupItem(try OpenAI.TaskGroupItem.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userMessageItem(let value): try OpenAI.UserMessageItem.coder.json(value)
                case .assistantMessageItem(let value): try OpenAI.AssistantMessageItem.coder.json(value)
                case .widgetMessageItem(let value): try OpenAI.WidgetMessageItem.coder.json(value)
                case .clientToolCallItem(let value): try OpenAI.ClientToolCallItem.coder.json(value)
                case .taskItem(let value): try OpenAI.TaskItem.coder.json(value)
                case .taskGroupItem(let value): try OpenAI.TaskGroupItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
