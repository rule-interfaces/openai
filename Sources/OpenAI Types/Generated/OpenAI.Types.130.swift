public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponsesAudioUserMessage: Hashable, Sendable, JSON.Coded {
        public let role: OpenAI.ResponsesAudioUserMessage.Role
        public var content: [OpenAI.ResponsesUserInputContent]
        public var type: String?

        public init(content: [OpenAI.ResponsesUserInputContent], type: String? = nil) {
            self.content = content
            self.type = type
            self.role = .user
        }

        private init(role: OpenAI.ResponsesAudioUserMessage.Role, content: [OpenAI.ResponsesUserInputContent], type: String?) {
            self.role = role
            self.content = content
            self.type = type
        }
    }
}

extension OpenAI.ResponsesAudioUserMessage.Role {
    public var description: String { rawValue }
}

extension OpenAI.ResponsesAudioUserMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
