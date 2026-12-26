public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatSessionChatkitConfiguration: Hashable, Sendable, JSON.Coded {
        public var automaticThreadTitling: OpenAI.ChatSessionAutomaticThreadTitling
        public var fileUpload: OpenAI.ChatSessionFileUpload
        public var history: OpenAI.ChatSessionHistory

        public init(automaticThreadTitling: OpenAI.ChatSessionAutomaticThreadTitling, fileUpload: OpenAI.ChatSessionFileUpload, history: OpenAI.ChatSessionHistory) {
            self.automaticThreadTitling = automaticThreadTitling
            self.fileUpload = fileUpload
            self.history = history
        }
    }
}
