public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputTokensDetailsResource2: Hashable, Sendable, JSON.Coded {
        public var cachedTokens: Int64

        public init(cachedTokens: Int64) {
            self.cachedTokens = cachedTokens
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputTokensDetailsResource2: Hashable, Sendable, JSON.Coded {
        public var reasoningTokens: Int64

        public init(reasoningTokens: Int64) {
            self.reasoningTokens = reasoningTokens
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputTextResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EncryptedContentResource: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var encryptedContent: String

        public init(type: String, encryptedContent: String) {
            self.type = type
            self.encryptedContent = encryptedContent
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomeParams: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var input: OpenAI.OutcomeInput
        public var maxIterations: Int64

        public init(model: String, input: OpenAI.OutcomeInput, maxIterations: Int64) {
            self.model = model
            self.input = input
            self.maxIterations = maxIterations
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpApprovalResponseParamMcpToolCall: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var decision: OpenAI.McpApprovalResponseParamMcpToolCall.Decision

        public init(type: String, decision: OpenAI.McpApprovalResponseParamMcpToolCall.Decision) {
            self.type = type
            self.decision = decision
        }
    }
}

extension OpenAI.McpApprovalResponseParamMcpToolCall {
    public enum Decision: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case approve
        case deny
        case cancel
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "approve": .approve
                case "deny": .deny
                case "cancel": .cancel
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .approve: "approve"
            case .deny: "deny"
            case .cancel: "cancel"
            case .other(let value): value
            }
        }
    }
}
