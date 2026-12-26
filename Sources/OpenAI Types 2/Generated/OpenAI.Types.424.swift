public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoFrameParam: Hashable, Sendable, JSON.Coded {
        public var timestampSeconds: Double
        public var imageUrl: String

        public init(timestampSeconds: Double, imageUrl: String) {
            self.timestampSeconds = timestampSeconds
            self.imageUrl = imageUrl
        }
    }
}
