public import JSON
public import JSON_Macros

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
