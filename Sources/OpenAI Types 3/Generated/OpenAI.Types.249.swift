public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoFrameOptions: Hashable, Sendable, JSON.Coded {
        public var fps: Double
        public var size: OpenAI.BetaVideoDimensions?
        public var crop: OpenAI.BetaVideoCrop?

        public init(fps: Double, size: OpenAI.BetaVideoDimensions? = nil, crop: OpenAI.BetaVideoCrop? = nil) {
            self.fps = fps
            self.size = size
            self.crop = crop
        }
    }
}
