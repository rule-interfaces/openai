public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMetadataParam: Hashable, Sendable, JSON.Coded {
        public var width: Int64
        public var height: Int64
        public var durationSeconds: Double
        public var hasAudio: Bool
        public var sourceFps: Double?

        public init(width: Int64, height: Int64, durationSeconds: Double, hasAudio: Bool, sourceFps: Double? = nil) {
            self.width = width
            self.height = height
            self.durationSeconds = durationSeconds
            self.hasAudio = hasAudio
            self.sourceFps = sourceFps
        }
    }
}
