public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInlineSkillSourceParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mediaType: String
        public var data: String

        public init(type: String, mediaType: String, data: String) {
            self.type = type
            self.mediaType = mediaType
            self.data = data
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaEncodedAudioFormatParam: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.BetaEncodedAudioFormatParam.TypeValue

        public init(type: OpenAI.BetaEncodedAudioFormatParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaEncodedAudioFormatParam {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case audioWav
        case audioMpeg
        case audioMp4
        case audioWebm
        case audioOgg
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "audio/wav": .audioWav
                case "audio/mpeg": .audioMpeg
                case "audio/mp4": .audioMp4
                case "audio/webm": .audioWebm
                case "audio/ogg": .audioOgg
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .audioWav: "audio/wav"
            case .audioMpeg: "audio/mpeg"
            case .audioMp4: "audio/mp4"
            case .audioWebm: "audio/webm"
            case .audioOgg: "audio/ogg"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaRawAudioFormatParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var sampleRate: Int64

        public init(type: String, sampleRate: Int64) {
            self.type = type
            self.sampleRate = sampleRate
        }
    }
}
