public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchActionResourceFindInPage: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.WebSearchActionResourceFindInPage.TypeValue
        public var url: String?
        public var pattern: String?

        public init(url: String? = nil, pattern: String? = nil) {
            self.url = url
            self.pattern = pattern
            self.type = .findInPage
        }

        private init(type: OpenAI.WebSearchActionResourceFindInPage.TypeValue, url: String?, pattern: String?) {
            self.type = type
            self.url = url
            self.pattern = pattern
        }
    }
}

extension OpenAI.WebSearchActionResourceFindInPage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WebSearchActionResourceFindInPage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case findInPage = "find_in_page"
    }
}
