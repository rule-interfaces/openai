public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoFrameOptionsParam: Hashable, Sendable, JSON.Coded {
        public var fps: Double
        public var size: OpenAI.BetaVideoDimensionsParam?
        public var crop: OpenAI.BetaVideoCropParam?

        public init(fps: Double, size: OpenAI.BetaVideoDimensionsParam? = nil, crop: OpenAI.BetaVideoCropParam? = nil) {
            self.fps = fps
            self.size = size
            self.crop = crop
        }
    }
}
