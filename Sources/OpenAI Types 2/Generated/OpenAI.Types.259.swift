public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RawAudioFormatParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RawAudioFormatParam.TypeValue
        public var sampleRate: Int64

        public init(sampleRate: Int64) {
            self.sampleRate = sampleRate
            self.type = .audioPcm
        }

        private init(type: OpenAI.RawAudioFormatParam.TypeValue, sampleRate: Int64) {
            self.type = type
            self.sampleRate = sampleRate
        }
    }
}

extension OpenAI.RawAudioFormatParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RawAudioFormatParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audioPcm = "audio/pcm"
    }
}
