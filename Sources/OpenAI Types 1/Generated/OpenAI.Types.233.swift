public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EncodedAudioFormatParam: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.EncodedAudioFormatParam.TypeValue

        public init(type: OpenAI.EncodedAudioFormatParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.EncodedAudioFormatParam.TypeValue {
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

    public var rawValue: String { description }

    public var description: String {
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

extension OpenAI.EncodedAudioFormatParam {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audioWav
        case audioMpeg
        case audioMp4
        case audioWebm
        case audioOgg
        case other(String)
    }
}
