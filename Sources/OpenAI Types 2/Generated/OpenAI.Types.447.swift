public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInlineSkillSourceParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveInlineSkillSourceParam.TypeValue
        public let mediaType: OpenAI.LiveInlineSkillSourceParam.MediaType
        public var data: String

        public init(data: String) {
            self.data = data
            self.type = .base64
            self.mediaType = .applicationZip
        }

        private init(type: OpenAI.LiveInlineSkillSourceParam.TypeValue, mediaType: OpenAI.LiveInlineSkillSourceParam.MediaType, data: String) {
            self.type = type
            self.mediaType = mediaType
            self.data = data
        }
    }
}

extension OpenAI.LiveInlineSkillSourceParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveInlineSkillSourceParam.MediaType {
    public var description: String { rawValue }
}

extension OpenAI.LiveInlineSkillSourceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case base64
    }
}

extension OpenAI.LiveInlineSkillSourceParam {
    public enum MediaType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationZip = "application/zip"
    }
}
