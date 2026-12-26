public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum BetaInputParam: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case betaInputItemList([OpenAI.BetaInputItem])
        indirect case betaResponsesAudioInputItemList([OpenAI.BetaResponsesAudioInputItem])
        case other(JSON)
    }
}

extension OpenAI.BetaInputParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .betaInputItemList(try JSON.Array(OpenAI.BetaInputItem.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .betaResponsesAudioInputItemList(try JSON.Array(OpenAI.BetaResponsesAudioInputItem.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .betaInputItemList(let value): try JSON.Array(OpenAI.BetaInputItem.coder).json(value)
                case .betaResponsesAudioInputItemList(let value): try JSON.Array(OpenAI.BetaResponsesAudioInputItem.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
