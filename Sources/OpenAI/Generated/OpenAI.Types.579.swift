public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoAudioParam: Hashable, Sendable, JSON.Coded {
        public var startSeconds: Double
        public var audioUrl: String

        public init(startSeconds: Double, audioUrl: String) {
            self.startSeconds = startSeconds
            self.audioUrl = audioUrl
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFileCitationBody: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fileId: String
        public var index: Int64
        public var filename: String

        public init(type: String, fileId: String, index: Int64, filename: String) {
            self.type = type
            self.fileId = fileId
            self.index = index
            self.filename = filename
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaUrlCitationBody: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var url: String
        public var startIndex: Int64
        public var endIndex: Int64
        public var title: String

        public init(type: String, url: String, startIndex: Int64, endIndex: Int64, title: String) {
            self.type = type
            self.url = url
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.title = title
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaContainerFileCitationBody: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var containerId: String
        public var fileId: String
        public var startIndex: Int64
        public var endIndex: Int64
        public var filename: String

        public init(type: String, containerId: String, fileId: String, startIndex: Int64, endIndex: Int64, filename: String) {
            self.type = type
            self.containerId = containerId
            self.fileId = fileId
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.filename = filename
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFilePath: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fileId: String
        public var index: Int64

        public init(type: String, fileId: String, index: Int64) {
            self.type = type
            self.fileId = fileId
            self.index = index
        }
    }
}
