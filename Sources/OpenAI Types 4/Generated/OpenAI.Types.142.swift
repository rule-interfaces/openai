public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaWebSearchToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.BetaWebSearchToolCall.TypeValue
        public var status: OpenAI.BetaWebSearchToolCall.Status
        public var agent: OpenAI.BetaAgentTag?
        public var action: OpenAI.BetaWebSearchToolCall.Action?
        public var results: [OpenAI.BetaWebSearchResult]?

        public init(
            id: String,
            status: OpenAI.BetaWebSearchToolCall.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            action: OpenAI.BetaWebSearchToolCall.Action? = nil,
            results: [OpenAI.BetaWebSearchResult]? = nil
        ) {
            self.id = id
            self.status = status
            self.agent = agent
            self.action = action
            self.results = results
            self.type = .webSearchCall
        }

        private init(
            id: String,
            type: OpenAI.BetaWebSearchToolCall.TypeValue,
            status: OpenAI.BetaWebSearchToolCall.Status,
            agent: OpenAI.BetaAgentTag?,
            action: OpenAI.BetaWebSearchToolCall.Action?,
            results: [OpenAI.BetaWebSearchResult]?
        ) {
            self.id = id
            self.type = type
            self.status = status
            self.agent = agent
            self.action = action
            self.results = results
        }
    }
}

extension OpenAI.BetaWebSearchToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaWebSearchToolCall.Status {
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

extension OpenAI.BetaWebSearchToolCall.Action {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("find_in_page") { return .betaWebSearchActionFind(try OpenAI.BetaWebSearchActionFind.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("search") { return .betaWebSearchActionSearch(try OpenAI.BetaWebSearchActionSearch.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("open_page") { return .betaWebSearchActionOpenPage(try OpenAI.BetaWebSearchActionOpenPage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaWebSearchActionSearch(let value): try OpenAI.BetaWebSearchActionSearch.coder.json(value)
                case .betaWebSearchActionOpenPage(let value): try OpenAI.BetaWebSearchActionOpenPage.coder.json(value)
                case .betaWebSearchActionFind(let value): try OpenAI.BetaWebSearchActionFind.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaWebSearchToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchCall = "web_search_call"
    }
}

extension OpenAI.BetaWebSearchToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case searching
        case completed
        case failed
        case incomplete
        case other(String)
    }
}

extension OpenAI.BetaWebSearchToolCall {
    public enum Action: Hashable, Sendable, JSON.Coded {
        indirect case betaWebSearchActionSearch(OpenAI.BetaWebSearchActionSearch)
        indirect case betaWebSearchActionOpenPage(OpenAI.BetaWebSearchActionOpenPage)
        indirect case betaWebSearchActionFind(OpenAI.BetaWebSearchActionFind)
        case other(JSON)
    }
}
