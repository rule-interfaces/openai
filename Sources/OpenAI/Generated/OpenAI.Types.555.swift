public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoDimensions: Hashable, Sendable, JSON.Coded {
        public var width: Int64
        public var height: Int64

        public init(width: Int64, height: Int64) {
            self.width = width
            self.height = height
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoCrop: Hashable, Sendable, JSON.Coded {
        public var width: Int64
        public var height: Int64
        public var x: Int64
        public var y: Int64

        public init(width: Int64, height: Int64, x: Int64, y: Int64) {
            self.width = width
            self.height = height
            self.x = x
            self.y = y
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoFrame: Hashable, Sendable, JSON.Coded {
        public var timestampSeconds: Double
        public var imageUrl: String?

        public init(timestampSeconds: Double, imageUrl: String? = nil) {
            self.timestampSeconds = timestampSeconds
            self.imageUrl = imageUrl
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoAudio: Hashable, Sendable, JSON.Coded {
        public var startSeconds: Double
        public var audioUrl: String?

        public init(startSeconds: Double, audioUrl: String? = nil) {
            self.startSeconds = startSeconds
            self.audioUrl = audioUrl
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFileCitationParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var index: Int64
        public var fileId: String
        public var filename: String

        public init(type: String, index: Int64, fileId: String, filename: String) {
            self.type = type
            self.index = index
            self.fileId = fileId
            self.filename = filename
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaUrlCitationParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var startIndex: Int64
        public var endIndex: Int64
        public var url: String
        public var title: String

        public init(type: String, startIndex: Int64, endIndex: Int64, url: String, title: String) {
            self.type = type
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.url = url
            self.title = title
        }
    }
}
