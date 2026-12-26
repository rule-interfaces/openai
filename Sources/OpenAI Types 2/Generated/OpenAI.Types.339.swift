public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReturnedInputAudioFormat: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var sampleRate: Int64?

        public init(type: String, sampleRate: Int64? = nil) {
            self.type = type
            self.sampleRate = sampleRate
        }
    }
}
