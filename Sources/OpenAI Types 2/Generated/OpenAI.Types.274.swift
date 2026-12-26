public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchActionOpenPage: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.WebSearchActionOpenPage.TypeValue
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.url = url
            self.type = .openPage
        }

        private init(type: OpenAI.WebSearchActionOpenPage.TypeValue, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?) {
            self.type = type
            self.url = url
        }
    }
}

extension OpenAI.WebSearchActionOpenPage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WebSearchActionOpenPage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openPage = "open_page"
    }
}
