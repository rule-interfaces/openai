public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearchToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.FileSearchToolCall.TypeValue
        public var status: OpenAI.FileSearchToolCall.Status
        public var queries: [String]
        public var results: [OpenAI.FileSearchToolCall.Results]?

        public init(id: String, status: OpenAI.FileSearchToolCall.Status, queries: [String], results: [OpenAI.FileSearchToolCall.Results]? = nil) {
            self.id = id
            self.status = status
            self.queries = queries
            self.results = results
            self.type = .fileSearchCall
        }

        private init(id: String, type: OpenAI.FileSearchToolCall.TypeValue, status: OpenAI.FileSearchToolCall.Status, queries: [String], results: [OpenAI.FileSearchToolCall.Results]?) {
            self.id = id
            self.type = type
            self.status = status
            self.queries = queries
            self.results = results
        }
    }
}

extension OpenAI.FileSearchToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FileSearchToolCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "searching": .searching
            case "completed": .completed
            case "incomplete": .incomplete
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .searching: "searching"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenAI.FileSearchToolCall.Results.Attributes {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.FileSearchToolCall.Results {
    public enum Attributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension OpenAI.FileSearchToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearchCall = "file_search_call"
    }
}

extension OpenAI.FileSearchToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case searching
        case completed
        case incomplete
        case failed
        case other(String)
    }
}

extension OpenAI.FileSearchToolCall {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var fileId: String?
        public var text: String?
        public var filename: String?
        public var attributes: [String: OpenAI.FileSearchToolCall.Results.Attributes]?
        public var score: Double?

        public init(fileId: String? = nil, text: String? = nil, filename: String? = nil, attributes: [String: OpenAI.FileSearchToolCall.Results.Attributes]? = nil, score: Double? = nil) {
            self.fileId = fileId
            self.text = text
            self.filename = filename
            self.attributes = attributes
            self.score = score
        }
    }
}
