public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoFrameOptionsParam: Hashable, Sendable, JSON.Coded {
        public var fps: Double
        public var size: OpenAI.VideoDimensionsParam?
        public var crop: OpenAI.VideoCropParam?

        public init(fps: Double, size: OpenAI.VideoDimensionsParam? = nil, crop: OpenAI.VideoCropParam? = nil) {
            self.fps = fps
            self.size = size
            self.crop = crop
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMetadataParam: Hashable, Sendable, JSON.Coded {
        public var width: Int64
        public var height: Int64
        public var durationSeconds: Double
        public var hasAudio: Bool
        public var sourceFps: Double?

        public init(width: Int64, height: Int64, durationSeconds: Double, hasAudio: Bool, sourceFps: Double? = nil) {
            self.width = width
            self.height = height
            self.durationSeconds = durationSeconds
            self.hasAudio = hasAudio
            self.sourceFps = sourceFps
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMediaParam: Hashable, Sendable, JSON.Coded {
        public var frames: [OpenAI.VideoFrameParam]?
        public var audio: OpenAI.VideoAudioParam?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(frames: [OpenAI.VideoFrameParam]? = nil, audio: OpenAI.VideoAudioParam? = nil, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.frames = frames
            self.audio = audio
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputAudioContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var audioUrl: String?
        public var fileId: String?
        public var format: OpenAI.BetaReturnedInputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?

        public init(
            type: String,
            audioUrl: String? = nil,
            fileId: String? = nil,
            format: OpenAI.BetaReturnedInputAudioFormat? = nil,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig? = nil
        ) {
            self.type = type
            self.audioUrl = audioUrl
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}
