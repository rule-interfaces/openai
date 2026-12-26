public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    public enum BetaInputAudioParam: Hashable, Sendable, JSON.Coded {
        indirect case betaInputAudioUrlParam(OpenAI.BetaInputAudioUrlParam)
        indirect case betaInputAudioFileParam(OpenAI.BetaInputAudioFileParam)
        case other(JSON)
    }
}

extension OpenAI.BetaInputAudioParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_audio") {
                    do throws(JSON.Error) {
                        return .betaInputAudioUrlParam(try OpenAI.BetaInputAudioUrlParam.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("input_audio") { return .betaInputAudioFileParam(try OpenAI.BetaInputAudioFileParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaInputAudioUrlParam(let value): try OpenAI.BetaInputAudioUrlParam.coder.json(value)
                case .betaInputAudioFileParam(let value): try OpenAI.BetaInputAudioFileParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
