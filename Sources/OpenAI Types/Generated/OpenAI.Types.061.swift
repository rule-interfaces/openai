public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    public enum BetaResponsesAudioInputItem: Hashable, Sendable, JSON.Coded {
        indirect case betaResponsesAudioUserMessage(OpenAI.BetaResponsesAudioUserMessage)
        indirect case betaResponsesFunctionCallOutputItemParam(OpenAI.BetaResponsesFunctionCallOutputItemParam)
        indirect case betaResponsesCustomToolCallOutputItemParam(OpenAI.BetaResponsesCustomToolCallOutputItemParam)
        indirect case betaInputItem(OpenAI.BetaResponsesAudioInputItem.BetaInputItem)
        indirect case any(OpenAI.BetaVideoInputItemParam)
        indirect case betaEasyInputMessage(OpenAI.BetaEasyInputMessage)
        case other(JSON)
    }
}

extension OpenAI.BetaResponsesAudioInputItem.BetaInputItem {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("program") { return .betaProgramItemParam(try OpenAI.BetaProgramItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("program_output") { return .betaProgramOutputItemParam(try OpenAI.BetaProgramOutputItemParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("compaction_trigger") { return .betaCompactionTriggerItemParam(try OpenAI.BetaCompactionTriggerItemParam.coder.parse(json: json)) }
                if json.isObject && OpenAI.has(json, ["role", "content"]) { return .betaEasyInputMessage(try OpenAI.BetaEasyInputMessage.coder.parse(json: json)) }
                if json.isObject && OpenAI.has(json, ["id"]) { return .betaItemReferenceParam(try OpenAI.BetaItemReferenceParam.coder.parse(json: json)) }
                if json.isObject { return .betaItem(try OpenAI.BetaItem.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaEasyInputMessage(let value): try OpenAI.BetaEasyInputMessage.coder.json(value)
                case .betaItem(let value): try OpenAI.BetaItem.coder.json(value)
                case .betaCompactionTriggerItemParam(let value): try OpenAI.BetaCompactionTriggerItemParam.coder.json(value)
                case .betaItemReferenceParam(let value): try OpenAI.BetaItemReferenceParam.coder.json(value)
                case .betaProgramItemParam(let value): try OpenAI.BetaProgramItemParam.coder.json(value)
                case .betaProgramOutputItemParam(let value): try OpenAI.BetaProgramOutputItemParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaResponsesAudioInputItem {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("custom_tool_call_output") {
                    return .betaResponsesCustomToolCallOutputItemParam(try OpenAI.BetaResponsesCustomToolCallOutputItemParam.coder.parse(json: json))
                }
                if json.isObject && json["role"] == .string("user") { return .betaResponsesAudioUserMessage(try OpenAI.BetaResponsesAudioUserMessage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call_output") {
                    return .betaResponsesFunctionCallOutputItemParam(try OpenAI.BetaResponsesFunctionCallOutputItemParam.coder.parse(json: json))
                }
                if json.isObject && OpenAI.has(json, ["role", "content"]) { return .betaEasyInputMessage(try OpenAI.BetaEasyInputMessage.coder.parse(json: json)) }
                if json.isObject { return .betaInputItem(try OpenAI.BetaResponsesAudioInputItem.BetaInputItem.coder.parse(json: json)) }
                if true { return .any(try OpenAI.BetaVideoInputItemParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaResponsesAudioUserMessage(let value): try OpenAI.BetaResponsesAudioUserMessage.coder.json(value)
                case .betaResponsesFunctionCallOutputItemParam(let value): try OpenAI.BetaResponsesFunctionCallOutputItemParam.coder.json(value)
                case .betaResponsesCustomToolCallOutputItemParam(let value): try OpenAI.BetaResponsesCustomToolCallOutputItemParam.coder.json(value)
                case .betaInputItem(let value): try OpenAI.BetaResponsesAudioInputItem.BetaInputItem.coder.json(value)
                case .any(let value): try OpenAI.BetaVideoInputItemParam.coder.json(value)
                case .betaEasyInputMessage(let value): try OpenAI.BetaEasyInputMessage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaResponsesAudioInputItem {
    public enum BetaInputItem: Hashable, Sendable, JSON.Coded {
        indirect case betaEasyInputMessage(OpenAI.BetaEasyInputMessage)
        indirect case betaItem(OpenAI.BetaItem)
        indirect case betaCompactionTriggerItemParam(OpenAI.BetaCompactionTriggerItemParam)
        indirect case betaItemReferenceParam(OpenAI.BetaItemReferenceParam)
        indirect case betaProgramItemParam(OpenAI.BetaProgramItemParam)
        indirect case betaProgramOutputItemParam(OpenAI.BetaProgramOutputItemParam)
        case other(JSON)
    }
}
