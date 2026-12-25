public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaAgentMessageItemParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var author: String
        public var recipient: String
        public var content: [OpenAI.BetaAgentMessageItemParam.Content]
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?

        public init(type: String, author: String, recipient: String, content: [OpenAI.BetaAgentMessageItemParam.Content], agent: OpenAI.BetaAgentTagParam? = nil, id: String? = nil) {
            self.type = type
            self.author = author
            self.recipient = recipient
            self.content = content
            self.agent = agent
            self.id = id
        }
    }
}

extension OpenAI.BetaAgentMessageItemParam {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case betaInputTextContentParam(OpenAI.BetaInputTextContentParam)
        indirect case betaInputImageContentParamAutoParam(OpenAI.BetaInputImageContentParamAutoParam)
        indirect case betaEncryptedContentParam(OpenAI.BetaEncryptedContentParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .betaInputTextContentParam(try OpenAI.BetaInputTextContentParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("encrypted_content") { return .betaEncryptedContentParam(try OpenAI.BetaEncryptedContentParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .betaInputImageContentParamAutoParam(try OpenAI.BetaInputImageContentParamAutoParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaInputTextContentParam(let value): try OpenAI.BetaInputTextContentParam.coder.json(value)
                    case .betaInputImageContentParamAutoParam(let value): try OpenAI.BetaInputImageContentParamAutoParam.coder.json(value)
                    case .betaEncryptedContentParam(let value): try OpenAI.BetaEncryptedContentParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
