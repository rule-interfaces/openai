public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageDeltaContentImageUrlObject: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public let type: OpenAI.MessageDeltaContentImageUrlObject.TypeValue
        public var imageUrl: OpenAI.MessageDeltaContentImageUrlObject.ImageUrl?

        public init(index: Int64, imageUrl: OpenAI.MessageDeltaContentImageUrlObject.ImageUrl? = nil) {
            self.index = index
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(index: Int64, type: OpenAI.MessageDeltaContentImageUrlObject.TypeValue, imageUrl: OpenAI.MessageDeltaContentImageUrlObject.ImageUrl?) {
            self.index = index
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension OpenAI.MessageDeltaContentImageUrlObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageDeltaContentImageUrlObject.ImageUrl.Detail {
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

extension OpenAI.MessageDeltaContentImageUrlObject.ImageUrl {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case high
        case other(String)
    }
}

extension OpenAI.MessageDeltaContentImageUrlObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}

extension OpenAI.MessageDeltaContentImageUrlObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var detail: OpenAI.MessageDeltaContentImageUrlObject.ImageUrl.Detail?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, detail: OpenAI.MessageDeltaContentImageUrlObject.ImageUrl.Detail? = nil) {
            self.url = url
            self.detail = detail
        }
    }
}
