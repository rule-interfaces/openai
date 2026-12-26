public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaComputerScreenshotImage: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaComputerScreenshotImage.TypeValue
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fileId: String?

        public init(imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, fileId: String? = nil) {
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.type = .computerScreenshot
        }

        private init(type: OpenAI.BetaComputerScreenshotImage.TypeValue, imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?, fileId: String?) {
            self.type = type
            self.imageUrl = imageUrl
            self.fileId = fileId
        }
    }
}

extension OpenAI.BetaComputerScreenshotImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaComputerScreenshotImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerScreenshot = "computer_screenshot"
    }
}
