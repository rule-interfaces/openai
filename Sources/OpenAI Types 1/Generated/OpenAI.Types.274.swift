public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatSessionAutomaticThreadTitling: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatSessionFileUpload: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var maxFileSize: Int64?
        public var maxFiles: Int64?

        public init(enabled: Bool, maxFileSize: Int64? = nil, maxFiles: Int64? = nil) {
            self.enabled = enabled
            self.maxFileSize = maxFileSize
            self.maxFiles = maxFiles
        }
    }
}
