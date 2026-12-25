public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RawAudioFormatParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var sampleRate: Int64

        public init(type: String, sampleRate: Int64) {
            self.type = type
            self.sampleRate = sampleRate
        }
    }
}
