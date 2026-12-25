public import JSON

extension OpenAI {
    public enum InputParam: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.InputItem])
        indirect case listValue([OpenAI.ResponsesAudioInputItem])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray {
                        do throws(JSON.Error) { return .list(try JSON.Array(OpenAI.InputItem.coder).parse(json: json)) } catch {}
                    }
                    if json.isArray { return .listValue(try JSON.Array(OpenAI.ResponsesAudioInputItem.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.InputItem.coder).json(value)
                    case .listValue(let value): try JSON.Array(OpenAI.ResponsesAudioInputItem.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
