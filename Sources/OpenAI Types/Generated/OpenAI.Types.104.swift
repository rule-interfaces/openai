public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    public enum ThreadItem: Hashable, Sendable, JSON.Coded {
        indirect case chatkitThreadItem(OpenAI.UserMessageItem)
        indirect case chatkitThreadItemValue(OpenAI.AssistantMessageItem)
        indirect case chatkitThreadItemValueValue(OpenAI.WidgetMessageItem)
        indirect case chatkitThreadItemValueValueValue(OpenAI.ClientToolCallItem)
        indirect case chatkitThreadItemValueValueValueValue(OpenAI.TaskItem)
        indirect case chatkitThreadItemValueValueValueValueValue(OpenAI.TaskGroupItem)
        case other(JSON)
    }
}

extension OpenAI.ThreadItem {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("chatkit.thread_item") && json["type"] == .string("chatkit.client_tool_call") {
                    return .chatkitThreadItemValueValueValue(try OpenAI.ClientToolCallItem.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("chatkit.thread_item") && json["type"] == .string("chatkit.user_message") {
                    return .chatkitThreadItem(try OpenAI.UserMessageItem.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("chatkit.thread_item") && json["type"] == .string("chatkit.assistant_message") {
                    return .chatkitThreadItemValue(try OpenAI.AssistantMessageItem.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("chatkit.thread_item") && json["type"] == .string("chatkit.widget") {
                    return .chatkitThreadItemValueValue(try OpenAI.WidgetMessageItem.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("chatkit.thread_item") && json["type"] == .string("chatkit.task") {
                    return .chatkitThreadItemValueValueValueValue(try OpenAI.TaskItem.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("chatkit.thread_item") && json["type"] == .string("chatkit.task_group") {
                    return .chatkitThreadItemValueValueValueValueValue(try OpenAI.TaskGroupItem.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatkitThreadItem(let value): try OpenAI.UserMessageItem.coder.json(value)
                case .chatkitThreadItemValue(let value): try OpenAI.AssistantMessageItem.coder.json(value)
                case .chatkitThreadItemValueValue(let value): try OpenAI.WidgetMessageItem.coder.json(value)
                case .chatkitThreadItemValueValueValue(let value): try OpenAI.ClientToolCallItem.coder.json(value)
                case .chatkitThreadItemValueValueValueValue(let value): try OpenAI.TaskItem.coder.json(value)
                case .chatkitThreadItemValueValueValueValueValue(let value): try OpenAI.TaskGroupItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
