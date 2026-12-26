public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchActionResourceOpenPage: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.WebSearchActionResourceOpenPage.TypeValue
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
            self.type = .openPage
        }

        private init(type: OpenAI.WebSearchActionResourceOpenPage.TypeValue, url: String?) {
            self.type = type
            self.url = url
        }
    }
}

extension OpenAI.WebSearchActionResourceOpenPage.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WebSearchActionResourceOpenPage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openPage = "open_page"
    }
}
