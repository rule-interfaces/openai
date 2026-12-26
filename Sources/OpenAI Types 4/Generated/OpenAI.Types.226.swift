public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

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
