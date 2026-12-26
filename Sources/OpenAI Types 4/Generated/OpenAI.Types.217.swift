public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum WebSearchActionResource: Hashable, Sendable, JSON.Coded {
        indirect case webSearchActionResourceSearch(OpenAI.WebSearchActionResourceSearch)
        indirect case webSearchActionResourceOpenPage(OpenAI.WebSearchActionResourceOpenPage)
        indirect case webSearchActionResourceFindInPage(OpenAI.WebSearchActionResourceFindInPage)
        indirect case webSearchActionResourceOther(OpenAI.WebSearchActionResourceOther)
        case other(JSON)
    }
}

extension OpenAI.WebSearchActionResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("search") { return .webSearchActionResourceSearch(try OpenAI.WebSearchActionResourceSearch.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("open_page") { return .webSearchActionResourceOpenPage(try OpenAI.WebSearchActionResourceOpenPage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("find_in_page") { return .webSearchActionResourceFindInPage(try OpenAI.WebSearchActionResourceFindInPage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("other") { return .webSearchActionResourceOther(try OpenAI.WebSearchActionResourceOther.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .webSearchActionResourceSearch(let value): try OpenAI.WebSearchActionResourceSearch.coder.json(value)
                case .webSearchActionResourceOpenPage(let value): try OpenAI.WebSearchActionResourceOpenPage.coder.json(value)
                case .webSearchActionResourceFindInPage(let value): try OpenAI.WebSearchActionResourceFindInPage.coder.json(value)
                case .webSearchActionResourceOther(let value): try OpenAI.WebSearchActionResourceOther.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
