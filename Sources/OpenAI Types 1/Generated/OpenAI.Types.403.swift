public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaUrlCitationParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaUrlCitationParam.TypeValue
        public var startIndex: Int64
        public var endIndex: Int64
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var title: String

        public init(startIndex: Int64, endIndex: Int64, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, title: String) {
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.url = url
            self.title = title
            self.type = .urlCitation
        }

        private init(type: OpenAI.BetaUrlCitationParam.TypeValue, startIndex: Int64, endIndex: Int64, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, title: String) {
            self.type = type
            self.startIndex = startIndex
            self.endIndex = endIndex
            self.url = url
            self.title = title
        }
    }
}

extension OpenAI.BetaUrlCitationParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaUrlCitationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urlCitation = "url_citation"
    }
}
