public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoMedia: Hashable, Sendable, JSON.Coded {
        public var frames: [OpenAI.BetaVideoFrame]?
        public var audio: OpenAI.BetaVideoAudio?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?

        public init(frames: [OpenAI.BetaVideoFrame]? = nil, audio: OpenAI.BetaVideoAudio? = nil, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig? = nil) {
            self.frames = frames
            self.audio = audio
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}
