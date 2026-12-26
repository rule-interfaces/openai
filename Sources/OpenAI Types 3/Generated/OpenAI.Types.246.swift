public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    public enum BetaWebSearchResult: Hashable, Sendable, JSON.Coded {
        indirect case textResult(OpenAI.BetaWebSearchResult.TextResult)
        indirect case betaWebSearchImageResult(OpenAI.BetaWebSearchImageResult)
        case other(JSON)
    }
}

extension OpenAI.BetaWebSearchResult.TextResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaWebSearchResult.TextResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textResult = "text_result"
    }
}

extension OpenAI.BetaWebSearchResult {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image_result") { return .betaWebSearchImageResult(try OpenAI.BetaWebSearchImageResult.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text_result") { return .textResult(try OpenAI.BetaWebSearchResult.TextResult.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textResult(let value): try OpenAI.BetaWebSearchResult.TextResult.coder.json(value)
                case .betaWebSearchImageResult(let value): try OpenAI.BetaWebSearchImageResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaWebSearchResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextResult: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaWebSearchResult.TextResult.TypeValue
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var title: String?
        public var snippet: String?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, title: String? = nil, snippet: String? = nil) {
            self.url = url
            self.title = title
            self.snippet = snippet
            self.type = .textResult
        }

        private init(type: OpenAI.BetaWebSearchResult.TextResult.TypeValue, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?, title: String?, snippet: String?) {
            self.type = type
            self.url = url
            self.title = title
            self.snippet = snippet
        }
    }
}
