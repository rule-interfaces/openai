public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoFrameOptions: Hashable, Sendable, JSON.Coded {
        public var fps: Double
        public var size: OpenAI.VideoDimensions?
        public var crop: OpenAI.VideoCrop?

        public init(fps: Double, size: OpenAI.VideoDimensions? = nil, crop: OpenAI.VideoCrop? = nil) {
            self.fps = fps
            self.size = size
            self.crop = crop
        }
    }
}
