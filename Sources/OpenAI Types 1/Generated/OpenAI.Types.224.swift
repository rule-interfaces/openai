public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaRawAudioFormatParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaRawAudioFormatParam.TypeValue
        public var sampleRate: Int64

        public init(sampleRate: Int64) {
            self.sampleRate = sampleRate
            self.type = .audioPcm
        }

        private init(type: OpenAI.BetaRawAudioFormatParam.TypeValue, sampleRate: Int64) {
            self.type = type
            self.sampleRate = sampleRate
        }
    }
}

extension OpenAI.BetaRawAudioFormatParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaRawAudioFormatParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audioPcm = "audio/pcm"
    }
}
