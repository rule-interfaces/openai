public import JSON
public import JSON_Macros

extension OpenAI {
    public enum WebSearchResult: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.WebSearchResult.Object)
        indirect case webSearchImageResult(OpenAI.WebSearchImageResult)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("image_result") { return .webSearchImageResult(try OpenAI.WebSearchImageResult.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("text_result") { return .object(try OpenAI.WebSearchResult.Object.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try OpenAI.WebSearchResult.Object.coder.json(value)
                    case .webSearchImageResult(let value): try OpenAI.WebSearchImageResult.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.WebSearchResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var url: String?
        public var title: String?
        public var snippet: String?

        public init(type: String, url: String? = nil, title: String? = nil, snippet: String? = nil) {
            self.type = type
            self.url = url
            self.title = title
            self.snippet = snippet
        }
    }
}

extension OpenAI {
    public enum ToolCallCaller: Hashable, Sendable, JSON.Coded {
        indirect case directToolCallCaller(OpenAI.DirectToolCallCaller)
        indirect case programToolCallCaller(OpenAI.ProgramToolCallCaller)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("program") { return .programToolCallCaller(try OpenAI.ProgramToolCallCaller.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("direct") { return .directToolCallCaller(try OpenAI.DirectToolCallCaller.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .directToolCallCaller(let value): try OpenAI.DirectToolCallCaller.coder.json(value)
                    case .programToolCallCaller(let value): try OpenAI.ProgramToolCallCaller.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
