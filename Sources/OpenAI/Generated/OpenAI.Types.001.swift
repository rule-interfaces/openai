public import JSON

extension OpenAI {
    public enum BetaModelIdsCompaction: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.BetaModelIdsResponses)
        indirect case text(String)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true { return .any(try OpenAI.BetaModelIdsResponses.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try OpenAI.BetaModelIdsResponses.coder.json(value)
                    case .text(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    public enum BetaInputParam: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.BetaInputItem])
        indirect case listValue([OpenAI.BetaResponsesAudioInputItem])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray {
                        do throws(JSON.Error) { return .list(try JSON.Array(OpenAI.BetaInputItem.coder).parse(json: json)) } catch {}
                    }
                    if json.isArray { return .listValue(try JSON.Array(OpenAI.BetaResponsesAudioInputItem.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.BetaInputItem.coder).json(value)
                    case .listValue(let value): try JSON.Array(OpenAI.BetaResponsesAudioInputItem.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
