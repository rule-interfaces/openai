public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoMediaParam: Hashable, Sendable, JSON.Coded {
        public var frames: [OpenAI.BetaVideoFrameParam]?
        public var audio: OpenAI.BetaVideoAudioParam?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(frames: [OpenAI.BetaVideoFrameParam]? = nil, audio: OpenAI.BetaVideoAudioParam? = nil, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil) {
            self.frames = frames
            self.audio = audio
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}
