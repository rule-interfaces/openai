public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineSkillSourceParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InlineSkillSourceParam.TypeValue
        public let mediaType: OpenAI.InlineSkillSourceParam.MediaType
        public var data: String

        public init(data: String) {
            self.data = data
            self.type = .base64
            self.mediaType = .applicationZip
        }

        private init(type: OpenAI.InlineSkillSourceParam.TypeValue, mediaType: OpenAI.InlineSkillSourceParam.MediaType, data: String) {
            self.type = type
            self.mediaType = mediaType
            self.data = data
        }
    }
}

extension OpenAI.InlineSkillSourceParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InlineSkillSourceParam.MediaType {
    public var description: String { rawValue }
}

extension OpenAI.InlineSkillSourceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case base64
    }
}

extension OpenAI.InlineSkillSourceParam {
    public enum MediaType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationZip = "application/zip"
    }
}
