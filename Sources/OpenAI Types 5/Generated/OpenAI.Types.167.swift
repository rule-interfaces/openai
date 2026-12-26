public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    public enum InputAudioParam: Hashable, Sendable, JSON.Coded {
        indirect case inputAudioUrlParam(OpenAI.InputAudioUrlParam)
        indirect case inputAudioFileParam(OpenAI.InputAudioFileParam)
        case other(JSON)
    }
}

extension OpenAI.InputAudioParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_audio") {
                    do throws(JSON.Error) {
                        return .inputAudioUrlParam(try OpenAI.InputAudioUrlParam.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("input_audio") { return .inputAudioFileParam(try OpenAI.InputAudioFileParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputAudioUrlParam(let value): try OpenAI.InputAudioUrlParam.coder.json(value)
                case .inputAudioFileParam(let value): try OpenAI.InputAudioFileParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
