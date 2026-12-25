public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAssistantsResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.AssistantObject]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(object: String, data: [OpenAI.AssistantObject], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantToolsCode: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantToolsFileSearch: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fileSearch: OpenAI.AssistantToolsFileSearch.FileSearch?

        public init(type: String, fileSearch: OpenAI.AssistantToolsFileSearch.FileSearch? = nil) {
            self.type = type
            self.fileSearch = fileSearch
        }
    }
}

extension OpenAI.AssistantToolsFileSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var maxNumResults: Int64?
        public var rankingOptions: OpenAI.FileSearchRankingOptions?

        public init(maxNumResults: Int64? = nil, rankingOptions: OpenAI.FileSearchRankingOptions? = nil) {
            self.maxNumResults = maxNumResults
            self.rankingOptions = rankingOptions
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantToolsFunction: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var function: OpenAI.FunctionObject

        public init(type: String, function: OpenAI.FunctionObject) {
            self.type = type
            self.function = function
        }
    }
}

extension OpenAI {
    public enum AssistantsApiResponseFormatOption: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case responseFormatText(OpenAI.ResponseFormatText)
        indirect case responseFormatJsonObject(OpenAI.ResponseFormatJsonObject)
        indirect case responseFormatJsonSchema(OpenAI.ResponseFormatJsonSchema)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("json_schema") { return .responseFormatJsonSchema(try OpenAI.ResponseFormatJsonSchema.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("text") { return .responseFormatText(try OpenAI.ResponseFormatText.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("json_object") { return .responseFormatJsonObject(try OpenAI.ResponseFormatJsonObject.coder.parse(json: json)) }
                    if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .auto(let value): try String.coder.json(value)
                    case .responseFormatText(let value): try OpenAI.ResponseFormatText.coder.json(value)
                    case .responseFormatJsonObject(let value): try OpenAI.ResponseFormatJsonObject.coder.json(value)
                    case .responseFormatJsonSchema(let value): try OpenAI.ResponseFormatJsonSchema.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
