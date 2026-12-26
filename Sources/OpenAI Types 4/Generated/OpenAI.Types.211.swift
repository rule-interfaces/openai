public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMedia: Hashable, Sendable, JSON.Coded {
        public var frames: [OpenAI.VideoFrame]?
        public var audio: OpenAI.VideoAudio?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?

        public init(frames: [OpenAI.VideoFrame]? = nil, audio: OpenAI.VideoAudio? = nil, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig? = nil) {
            self.frames = frames
            self.audio = audio
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}
