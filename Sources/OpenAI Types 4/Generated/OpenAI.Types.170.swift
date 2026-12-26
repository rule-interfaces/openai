public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum WebSearchResult: Hashable, Sendable, JSON.Coded {
        indirect case textResult(OpenAI.WebSearchResult.TextResult)
        indirect case webSearchImageResult(OpenAI.WebSearchImageResult)
        case other(JSON)
    }
}

extension OpenAI.WebSearchResult.TextResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WebSearchResult.TextResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textResult = "text_result"
    }
}

extension OpenAI.WebSearchResult {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image_result") { return .webSearchImageResult(try OpenAI.WebSearchImageResult.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text_result") { return .textResult(try OpenAI.WebSearchResult.TextResult.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textResult(let value): try OpenAI.WebSearchResult.TextResult.coder.json(value)
                case .webSearchImageResult(let value): try OpenAI.WebSearchImageResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.WebSearchResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextResult: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.WebSearchResult.TextResult.TypeValue
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var title: String?
        public var snippet: String?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, title: String? = nil, snippet: String? = nil) {
            self.url = url
            self.title = title
            self.snippet = snippet
            self.type = .textResult
        }

        private init(type: OpenAI.WebSearchResult.TextResult.TypeValue, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?, title: String?, snippet: String?) {
            self.type = type
            self.url = url
            self.title = title
            self.snippet = snippet
        }
    }
}
