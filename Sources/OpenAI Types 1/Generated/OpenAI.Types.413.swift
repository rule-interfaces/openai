public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalItemInputImage: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EvalItemInputImage.TypeValue
        public var imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var detail: String?

        public init(imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, detail: String? = nil) {
            self.imageUrl = imageUrl
            self.detail = detail
            self.type = .inputImage
        }

        private init(type: OpenAI.EvalItemInputImage.TypeValue, imageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, detail: String?) {
            self.type = type
            self.imageUrl = imageUrl
            self.detail = detail
        }
    }
}

extension OpenAI.EvalItemInputImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EvalItemInputImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputImage = "input_image"
    }
}
