public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlCitationBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.UrlCitationBody.TypeValue
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var startIndex: Int64
        public var endIndex: Int64
        public var title: String

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, startIndex: Int64, endIndex: Int64, title: String) {
            self.url = url
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.title = title
            self.type = .urlCitation
        }

        private init(type: OpenAI.UrlCitationBody.TypeValue, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, startIndex: Int64, endIndex: Int64, title: String) {
            self.type = type
            self.url = url
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.title = title
        }
    }
}

extension OpenAI.UrlCitationBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.UrlCitationBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urlCitation = "url_citation"
    }
}
