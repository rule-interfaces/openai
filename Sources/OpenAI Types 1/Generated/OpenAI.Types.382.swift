public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInlineSkillSourceParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaInlineSkillSourceParam.TypeValue
        public let mediaType: OpenAI.BetaInlineSkillSourceParam.MediaType
        public var data: String

        public init(data: String) {
            self.data = data
            self.type = .base64
            self.mediaType = .applicationZip
        }

        private init(type: OpenAI.BetaInlineSkillSourceParam.TypeValue, mediaType: OpenAI.BetaInlineSkillSourceParam.MediaType, data: String) {
            self.type = type
            self.mediaType = mediaType
            self.data = data
        }
    }
}

extension OpenAI.BetaInlineSkillSourceParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaInlineSkillSourceParam.MediaType {
    public var description: String { rawValue }
}

extension OpenAI.BetaInlineSkillSourceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case base64
    }
}

extension OpenAI.BetaInlineSkillSourceParam {
    public enum MediaType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationZip = "application/zip"
    }
}
