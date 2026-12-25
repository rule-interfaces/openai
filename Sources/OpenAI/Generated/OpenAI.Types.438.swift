public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentTextAnnotationsFilePathObject: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String
        public var filePath: OpenAI.MessageContentTextAnnotationsFilePathObject.FilePath
        public var startIndex: Int64
        public var endIndex: Int64

        public init(type: String, text: String, filePath: OpenAI.MessageContentTextAnnotationsFilePathObject.FilePath, startIndex: Int64, endIndex: Int64) {
            self.type = type
            self.text = text
            self.filePath = filePath
            self.startIndex = startIndex
            self.endIndex = endIndex
        }
    }
}

extension OpenAI.MessageContentTextAnnotationsFilePathObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePath: Hashable, Sendable, JSON.Coded {
        public var fileId: String

        public init(fileId: String) {
            self.fileId = fileId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreSearchResultContentObject: Hashable, Sendable, JSON.Coded {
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
    public struct ChatkitWorkflowTracing: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatSessionHistory: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var recentThreads: Int64?

        public init(enabled: Bool, recentThreads: Int64? = nil) {
            self.enabled = enabled
            self.recentThreads = recentThreads
        }
    }
}
