public import JSON
public import JSON_Macros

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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowTracingParam: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomaticThreadTitlingParam: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileUploadParam: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var maxFileSize: Int64?
        public var maxFiles: Int64?

        public init(enabled: Bool? = nil, maxFileSize: Int64? = nil, maxFiles: Int64? = nil) {
            self.enabled = enabled
            self.maxFileSize = maxFileSize
            self.maxFiles = maxFiles
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoryParam: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var recentThreads: Int64?

        public init(enabled: Bool? = nil, recentThreads: Int64? = nil) {
            self.enabled = enabled
            self.recentThreads = recentThreads
        }
    }
}
