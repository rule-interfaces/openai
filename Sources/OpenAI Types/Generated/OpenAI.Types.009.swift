public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAI {
    public enum InputItem: Hashable, Sendable, JSON.Coded {
        indirect case easyInputMessage(OpenAI.EasyInputMessage)
        indirect case item(OpenAI.Item)
        indirect case compactionTriggerItemParam(OpenAI.CompactionTriggerItemParam)
        indirect case itemReferenceParam(OpenAI.ItemReferenceParam)
        indirect case programItemParam(OpenAI.ProgramItemParam)
        indirect case programOutputItemParam(OpenAI.ProgramOutputItemParam)
        case other(JSON)
    }
}

extension OpenAI.InputItem {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("program") { return .programItemParam(try OpenAI.ProgramItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("program_output") { return .programOutputItemParam(try OpenAI.ProgramOutputItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("compaction_trigger") { return .compactionTriggerItemParam(try OpenAI.CompactionTriggerItemParam.coder.parse(json: json)) }
                if json.isObject && OpenAI.has(json, ["role", "content"]) { return .easyInputMessage(try OpenAI.EasyInputMessage.coder.parse(json: json)) }
                if json.isObject && OpenAI.has(json, ["id"]) { return .itemReferenceParam(try OpenAI.ItemReferenceParam.coder.parse(json: json)) }
                if json.isObject { return .item(try OpenAI.Item.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .easyInputMessage(let value): try OpenAI.EasyInputMessage.coder.json(value)
                case .item(let value): try OpenAI.Item.coder.json(value)
                case .compactionTriggerItemParam(let value): try OpenAI.CompactionTriggerItemParam.coder.json(value)
                case .itemReferenceParam(let value): try OpenAI.ItemReferenceParam.coder.json(value)
                case .programItemParam(let value): try OpenAI.ProgramItemParam.coder.json(value)
                case .programOutputItemParam(let value): try OpenAI.ProgramOutputItemParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
