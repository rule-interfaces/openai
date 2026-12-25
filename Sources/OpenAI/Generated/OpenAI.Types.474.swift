public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotateMcpOauthRefreshParam: Hashable, Sendable, JSON.Coded {
        public var refreshToken: String?
        public var scope: String?
        public var tokenEndpointAuth: OpenAI.RotateMcpOauthTokenEndpointAuthParam?

        public init(refreshToken: String? = nil, scope: String? = nil, tokenEndpointAuth: OpenAI.RotateMcpOauthTokenEndpointAuthParam? = nil) {
            self.refreshToken = refreshToken
            self.scope = scope
            self.tokenEndpointAuth = tokenEndpointAuth
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionMessageToolCallChunk: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var id: String?
        public var type: String?
        public var function: OpenAI.ChatCompletionMessageToolCallChunk.Function?

        public init(index: Int64, id: String? = nil, type: String? = nil, function: OpenAI.ChatCompletionMessageToolCallChunk.Function? = nil) {
            self.index = index
            self.id = id
            self.type = type
            self.function = function
        }
    }
}

extension OpenAI.ChatCompletionMessageToolCallChunk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var arguments: String?

        public init(name: String? = nil, arguments: String? = nil) {
            self.name = name
            self.arguments = arguments
        }
    }
}

extension OpenAI {
    public enum BetaResponsesUserInputContent: Hashable, Sendable, JSON.Coded {
        indirect case betaInputTextContentParam(OpenAI.BetaInputTextContentParam)
        indirect case betaInputImageContentParamAutoParam(OpenAI.BetaInputImageContentParamAutoParam)
        indirect case betaInputFileContentParam(OpenAI.BetaInputFileContentParam)
        indirect case any(OpenAI.BetaInputAudioParam)
        indirect case anyValue(OpenAI.BetaVideoReferenceParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .betaInputTextContentParam(try OpenAI.BetaInputTextContentParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .betaInputImageContentParamAutoParam(try OpenAI.BetaInputImageContentParamAutoParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_file") { return .betaInputFileContentParam(try OpenAI.BetaInputFileContentParam.coder.parse(json: json)) }
                    if true {
                        do throws(JSON.Error) { return .any(try OpenAI.BetaInputAudioParam.coder.parse(json: json)) } catch {}
                    }
                    if true { return .anyValue(try OpenAI.BetaVideoReferenceParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaInputTextContentParam(let value): try OpenAI.BetaInputTextContentParam.coder.json(value)
                    case .betaInputImageContentParamAutoParam(let value): try OpenAI.BetaInputImageContentParamAutoParam.coder.json(value)
                    case .betaInputFileContentParam(let value): try OpenAI.BetaInputFileContentParam.coder.json(value)
                    case .any(let value): try OpenAI.BetaInputAudioParam.coder.json(value)
                    case .anyValue(let value): try OpenAI.BetaVideoReferenceParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
