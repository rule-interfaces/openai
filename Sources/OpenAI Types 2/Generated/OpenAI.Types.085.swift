public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentImageUrlObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MessageContentImageUrlObject.TypeValue
        public var imageUrl: OpenAI.MessageContentImageUrlObject.ImageUrl

        public init(imageUrl: OpenAI.MessageContentImageUrlObject.ImageUrl) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(type: OpenAI.MessageContentImageUrlObject.TypeValue, imageUrl: OpenAI.MessageContentImageUrlObject.ImageUrl) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension OpenAI.MessageContentImageUrlObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageContentImageUrlObject.ImageUrl.Detail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "low": .low
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .low: "low"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension OpenAI.MessageContentImageUrlObject.ImageUrl {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case high
        case other(String)
    }
}

extension OpenAI.MessageContentImageUrlObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}

extension OpenAI.MessageContentImageUrlObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var detail: OpenAI.MessageContentImageUrlObject.ImageUrl.Detail?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, detail: OpenAI.MessageContentImageUrlObject.ImageUrl.Detail? = nil) {
            self.url = url
            self.detail = detail
        }
    }
}
