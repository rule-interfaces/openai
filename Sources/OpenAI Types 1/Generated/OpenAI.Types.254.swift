public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreterOutputImage: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CodeInterpreterOutputImage.TypeValue
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.url = url
            self.type = .image
        }

        private init(type: OpenAI.CodeInterpreterOutputImage.TypeValue, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.type = type
            self.url = url
        }
    }
}

extension OpenAI.CodeInterpreterOutputImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CodeInterpreterOutputImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}
