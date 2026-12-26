public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum ToolCallCallerParam: Hashable, Sendable, JSON.Coded {
        indirect case directToolCallCallerParam(OpenAI.DirectToolCallCallerParam)
        indirect case programToolCallCallerParam(OpenAI.ProgramToolCallCallerParam)
        case other(JSON)
    }
}

extension OpenAI.ToolCallCallerParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("program") { return .programToolCallCallerParam(try OpenAI.ProgramToolCallCallerParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("direct") { return .directToolCallCallerParam(try OpenAI.DirectToolCallCallerParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .directToolCallCallerParam(let value): try OpenAI.DirectToolCallCallerParam.coder.json(value)
                case .programToolCallCallerParam(let value): try OpenAI.ProgramToolCallCallerParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
