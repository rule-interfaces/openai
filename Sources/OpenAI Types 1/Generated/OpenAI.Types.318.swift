public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaWebSearchActionFind: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaWebSearchActionFind.TypeValue
        public var pattern: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(pattern: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.pattern = pattern
            self.url = url
            self.type = .findInPage
        }

        private init(type: OpenAI.BetaWebSearchActionFind.TypeValue, pattern: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?) {
            self.type = type
            self.pattern = pattern
            self.url = url
        }
    }
}

extension OpenAI.BetaWebSearchActionFind.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaWebSearchActionFind {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case findInPage = "find_in_page"
    }
}
