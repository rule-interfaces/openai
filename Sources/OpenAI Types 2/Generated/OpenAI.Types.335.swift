public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchImageResult: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.WebSearchImageResult.TypeValue
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var sourceWebsiteUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var thumbnailUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var caption: String?
        public var imageWidth: Int64?
        public var imageHeight: Int64?
        public var thumbnailWidth: Int64?
        public var thumbnailHeight: Int64?

        public init(
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            sourceWebsiteUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            thumbnailUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            caption: String? = nil,
            imageWidth: Int64? = nil,
            imageHeight: Int64? = nil,
            thumbnailWidth: Int64? = nil,
            thumbnailHeight: Int64? = nil
        ) {
            self.imageUrl = imageUrl
            self.sourceWebsiteUrl = sourceWebsiteUrl
            self.thumbnailUrl = thumbnailUrl
            self.caption = caption
            self.imageWidth = imageWidth
            self.imageHeight = imageHeight
            self.thumbnailWidth = thumbnailWidth
            self.thumbnailHeight = thumbnailHeight
            self.type = .imageResult
        }

        private init(
            type: OpenAI.WebSearchImageResult.TypeValue,
            imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            sourceWebsiteUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            thumbnailUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            caption: String?,
            imageWidth: Int64?,
            imageHeight: Int64?,
            thumbnailWidth: Int64?,
            thumbnailHeight: Int64?
        ) {
            self.type = type
            self.imageUrl = imageUrl
            self.sourceWebsiteUrl = sourceWebsiteUrl
            self.thumbnailUrl = thumbnailUrl
            self.caption = caption
            self.imageWidth = imageWidth
            self.imageHeight = imageHeight
            self.thumbnailWidth = thumbnailWidth
            self.thumbnailHeight = thumbnailHeight
        }
    }
}

extension OpenAI.WebSearchImageResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WebSearchImageResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageResult = "image_result"
    }
}
