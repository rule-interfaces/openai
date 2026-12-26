public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptTextUsageTokens: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.TranscriptTextUsageTokens.TypeValue
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var totalTokens: Int64
        public var inputTokenDetails: OpenAI.TranscriptTextUsageTokens.InputTokenDetails?

        public init(inputTokens: Int64, outputTokens: Int64, totalTokens: Int64, inputTokenDetails: OpenAI.TranscriptTextUsageTokens.InputTokenDetails? = nil) {
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.totalTokens = totalTokens
            self.inputTokenDetails = inputTokenDetails
            self.type = .tokens
        }

        private init(
            type: OpenAI.TranscriptTextUsageTokens.TypeValue,
            inputTokens: Int64,
            outputTokens: Int64,
            totalTokens: Int64,
            inputTokenDetails: OpenAI.TranscriptTextUsageTokens.InputTokenDetails?
        ) {
            self.type = type
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.totalTokens = totalTokens
            self.inputTokenDetails = inputTokenDetails
        }
    }
}

extension OpenAI.TranscriptTextUsageTokens.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.TranscriptTextUsageTokens {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tokens
    }
}

extension OpenAI.TranscriptTextUsageTokens {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputTokenDetails: Hashable, Sendable, JSON.Coded {
        public var textTokens: Int64?
        public var audioTokens: Int64?

        public init(textTokens: Int64? = nil, audioTokens: Int64? = nil) {
            self.textTokens = textTokens
            self.audioTokens = audioTokens
        }
    }
}
