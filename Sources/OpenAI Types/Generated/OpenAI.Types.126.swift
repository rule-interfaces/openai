public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponsesAudioUserMessage: Hashable, Sendable, JSON.Coded {
        public let role: OpenAI.BetaResponsesAudioUserMessage.Role
        public var content: [OpenAI.BetaResponsesUserInputContent]
        public var type: String?

        public init(content: [OpenAI.BetaResponsesUserInputContent], type: String? = nil) {
            self.content = content
            self.type = type
            self.role = .user
        }

        private init(role: OpenAI.BetaResponsesAudioUserMessage.Role, content: [OpenAI.BetaResponsesUserInputContent], type: String?) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}

extension OpenAI.BetaResponsesAudioUserMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponsesAudioUserMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
