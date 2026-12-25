public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenUsageResource: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var inputTokensDetails: OpenAI.InputTokensDetailsResource2
        public var outputTokens: Int64
        public var outputTokensDetails: OpenAI.OutputTokensDetailsResource2
        public var totalTokens: Int64

        public init(inputTokens: Int64, inputTokensDetails: OpenAI.InputTokensDetailsResource2, outputTokens: Int64, outputTokensDetails: OpenAI.OutputTokensDetailsResource2, totalTokens: Int64) {
            self.inputTokens = inputTokens
            self.inputTokensDetails = inputTokensDetails
            self.outputTokens = outputTokens
            self.outputTokensDetails = outputTokensDetails
            self.totalTokens = totalTokens
        }
    }
}

extension OpenAI {
    public enum AgentContentResource: Hashable, Sendable, JSON.Coded {
        indirect case outputTextResource(OpenAI.OutputTextResource)
        indirect case encryptedContentResource(OpenAI.EncryptedContentResource)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("output_text") { return .outputTextResource(try OpenAI.OutputTextResource.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("encrypted_content") { return .encryptedContentResource(try OpenAI.EncryptedContentResource.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .outputTextResource(let value): try OpenAI.OutputTextResource.coder.json(value)
                    case .encryptedContentResource(let value): try OpenAI.EncryptedContentResource.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputParamAgentSessionInputSetOutcome: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var outcome: OpenAI.OutcomeParams

        public init(type: String, outcome: OpenAI.OutcomeParams) {
            self.type = type
            self.outcome = outcome
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputParamAgentSessionInputClearOutcome: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionInputParamAgentSessionInputMcpApprovalRequestResult: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var requestId: String
        public var response: OpenAI.McpApprovalResponseParamMcpToolCall

        public init(type: String, requestId: String, response: OpenAI.McpApprovalResponseParamMcpToolCall) {
            self.type = type
            self.requestId = requestId
            self.response = response
        }
    }
}
