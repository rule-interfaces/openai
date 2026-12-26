public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoFrameParam: Hashable, Sendable, JSON.Coded {
        public var timestampSeconds: Double
        public var imageUrl: String

        public init(timestampSeconds: Double, imageUrl: String) {
            self.timestampSeconds = timestampSeconds
            self.imageUrl = imageUrl
        }
    }
}
