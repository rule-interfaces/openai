public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorDetail: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var type: String
        public var code: String?
        public var param: String?
        public var misalignment: OpenAI.MisalignmentErrorDetailsResource?

        public init(message: String, type: String, code: String? = nil, param: String? = nil, misalignment: OpenAI.MisalignmentErrorDetailsResource? = nil) {
            self.message = message
            self.type = type
            self.code = code
            self.param = param
            self.misalignment = misalignment
        }
    }
}

extension OpenAI {
    public enum BetaResponsesAudioInputItem: Hashable, Sendable, JSON.Coded {
        indirect case betaResponsesAudioUserMessage(OpenAI.BetaResponsesAudioUserMessage)
        indirect case betaResponsesFunctionCallOutputItemParam(OpenAI.BetaResponsesFunctionCallOutputItemParam)
        indirect case betaResponsesCustomToolCallOutputItemParam(OpenAI.BetaResponsesCustomToolCallOutputItemParam)
        indirect case object(OpenAI.BetaResponsesAudioInputItem.Object)
        indirect case any(OpenAI.BetaVideoInputItemParam)
        indirect case betaEasyInputMessage(OpenAI.BetaEasyInputMessage)
        case other(JSON)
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
                    if json.isObject { return .object(try OpenAI.BetaResponsesAudioInputItem.Object.coder.parse(json: json)) }
                    if true { return .any(try OpenAI.BetaVideoInputItemParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaResponsesAudioUserMessage(let value): try OpenAI.BetaResponsesAudioUserMessage.coder.json(value)
                    case .betaResponsesFunctionCallOutputItemParam(let value): try OpenAI.BetaResponsesFunctionCallOutputItemParam.coder.json(value)
                    case .betaResponsesCustomToolCallOutputItemParam(let value): try OpenAI.BetaResponsesCustomToolCallOutputItemParam.coder.json(value)
                    case .object(let value): try OpenAI.BetaResponsesAudioInputItem.Object.coder.json(value)
                    case .any(let value): try OpenAI.BetaVideoInputItemParam.coder.json(value)
                    case .betaEasyInputMessage(let value): try OpenAI.BetaEasyInputMessage.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.BetaResponsesAudioInputItem {
    public enum Object: Hashable, Sendable, JSON.Coded {
        indirect case betaEasyInputMessage(OpenAI.BetaEasyInputMessage)
        indirect case betaItem(OpenAI.BetaItem)
        indirect case betaCompactionTriggerItemParam(OpenAI.BetaCompactionTriggerItemParam)
        indirect case betaItemReferenceParam(OpenAI.BetaItemReferenceParam)
        indirect case betaProgramItemParam(OpenAI.BetaProgramItemParam)
        indirect case betaProgramOutputItemParam(OpenAI.BetaProgramOutputItemParam)
        case other(JSON)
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
}
