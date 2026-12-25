public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsFileSearchObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var fileSearch: OpenAI.RunStepDetailsToolCallsFileSearchObject.FileSearch

        public init(id: String, type: String, fileSearch: OpenAI.RunStepDetailsToolCallsFileSearchObject.FileSearch) {
            self.id = id
            self.type = type
            self.fileSearch = fileSearch
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsFileSearchObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var rankingOptions: OpenAI.RunStepDetailsToolCallsFileSearchRankingOptionsObject?
        public var results: [OpenAI.RunStepDetailsToolCallsFileSearchResultObject]?

        public init(rankingOptions: OpenAI.RunStepDetailsToolCallsFileSearchRankingOptionsObject? = nil, results: [OpenAI.RunStepDetailsToolCallsFileSearchResultObject]? = nil) {
            self.rankingOptions = rankingOptions
            self.results = results
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsFunctionObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var function: OpenAI.RunStepDetailsToolCallsFunctionObject.Function

        public init(id: String, type: String, function: OpenAI.RunStepDetailsToolCallsFunctionObject.Function) {
            self.id = id
            self.type = type
            self.function = function
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsFunctionObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var arguments: String
        public var output: String?

        public init(name: String, arguments: String, output: String? = nil) {
            self.name = name
            self.arguments = arguments
            self.output = output
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentTextAnnotationsFileCitationObject: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String
        public var fileCitation: OpenAI.MessageContentTextAnnotationsFileCitationObject.FileCitation
        public var startIndex: Int64
        public var endIndex: Int64

        public init(type: String, text: String, fileCitation: OpenAI.MessageContentTextAnnotationsFileCitationObject.FileCitation, startIndex: Int64, endIndex: Int64) {
            self.type = type
            self.text = text
            self.fileCitation = fileCitation
            self.startIndex = startIndex
            self.endIndex = endIndex
        }
    }
}

extension OpenAI.MessageContentTextAnnotationsFileCitationObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileCitation: Hashable, Sendable, JSON.Coded {
        public var fileId: String

        public init(fileId: String) {
            self.fileId = fileId
        }
    }
}
