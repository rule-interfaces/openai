public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineCapabilitySourceParamBase64: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InlineCapabilitySourceParamBase64.TypeValue
        public let mediaType: OpenAI.InlineCapabilitySourceParamBase64.MediaType
        public var data: String

        public init(data: String) {
            self.data = data
            self.type = .base64
            self.mediaType = .applicationZip
        }

        private init(type: OpenAI.InlineCapabilitySourceParamBase64.TypeValue, mediaType: OpenAI.InlineCapabilitySourceParamBase64.MediaType, data: String) {
            self.type = type
            self.mediaType = mediaType
            self.data = data
        }
    }
}

extension OpenAI.InlineCapabilitySourceParamBase64.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InlineCapabilitySourceParamBase64.MediaType {
    public var description: String { rawValue }
}

extension OpenAI.InlineCapabilitySourceParamBase64 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case base64
    }
}

extension OpenAI.InlineCapabilitySourceParamBase64 {
    public enum MediaType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationZip = "application/zip"
    }
}
