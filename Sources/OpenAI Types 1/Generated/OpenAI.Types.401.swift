public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoAudio: Hashable, Sendable, JSON.Coded {
        public var startSeconds: Double
        public var audioUrl: String?

        public init(startSeconds: Double, audioUrl: String? = nil) {
            self.startSeconds = startSeconds
            self.audioUrl = audioUrl
        }
    }
}
