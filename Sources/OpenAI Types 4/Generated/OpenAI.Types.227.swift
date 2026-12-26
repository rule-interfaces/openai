public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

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
