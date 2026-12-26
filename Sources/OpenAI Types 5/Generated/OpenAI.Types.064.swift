public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.WebSearchToolCall.TypeValue
        public var status: OpenAI.WebSearchToolCall.Status
        public var action: OpenAI.WebSearchToolCall.Action?
        public var results: [OpenAI.WebSearchResult]?

        public init(id: String, status: OpenAI.WebSearchToolCall.Status, action: OpenAI.WebSearchToolCall.Action? = nil, results: [OpenAI.WebSearchResult]? = nil) {
            self.id = id
            self.status = status
            self.action = action
            self.results = results
            self.type = .webSearchCall
        }

        private init(id: String, type: OpenAI.WebSearchToolCall.TypeValue, status: OpenAI.WebSearchToolCall.Status, action: OpenAI.WebSearchToolCall.Action?, results: [OpenAI.WebSearchResult]?) {
            self.id = id
            self.type = type
            self.status = status
            self.action = action
            self.results = results
        }
    }
}

extension OpenAI.WebSearchToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WebSearchToolCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "searching": .searching
            case "completed": .completed
            case "failed": .failed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .searching: "searching"
        case .completed: "completed"
        case .failed: "failed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.WebSearchToolCall.Action {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("find_in_page") { return .webSearchActionFind(try OpenAI.WebSearchActionFind.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("search") { return .webSearchActionSearch(try OpenAI.WebSearchActionSearch.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("open_page") { return .webSearchActionOpenPage(try OpenAI.WebSearchActionOpenPage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .webSearchActionSearch(let value): try OpenAI.WebSearchActionSearch.coder.json(value)
                case .webSearchActionOpenPage(let value): try OpenAI.WebSearchActionOpenPage.coder.json(value)
                case .webSearchActionFind(let value): try OpenAI.WebSearchActionFind.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.WebSearchToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchCall = "web_search_call"
    }
}

extension OpenAI.WebSearchToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case searching
        case completed
        case failed
        case incomplete
        case other(String)
    }
}

extension OpenAI.WebSearchToolCall {
    public enum Action: Hashable, Sendable, JSON.Coded {
        indirect case webSearchActionSearch(OpenAI.WebSearchActionSearch)
        indirect case webSearchActionOpenPage(OpenAI.WebSearchActionOpenPage)
        indirect case webSearchActionFind(OpenAI.WebSearchActionFind)
        case other(JSON)
    }
}
