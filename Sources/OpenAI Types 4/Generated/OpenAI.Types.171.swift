public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum ToolCallCaller: Hashable, Sendable, JSON.Coded {
        indirect case directToolCallCaller(OpenAI.DirectToolCallCaller)
        indirect case programToolCallCaller(OpenAI.ProgramToolCallCaller)
        case other(JSON)
    }
}

extension OpenAI.ToolCallCaller {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("program") { return .programToolCallCaller(try OpenAI.ProgramToolCallCaller.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("direct") { return .directToolCallCaller(try OpenAI.DirectToolCallCaller.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .directToolCallCaller(let value): try OpenAI.DirectToolCallCaller.coder.json(value)
                case .programToolCallCaller(let value): try OpenAI.ProgramToolCallCaller.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
