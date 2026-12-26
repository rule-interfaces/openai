public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsFileSearchResultObject: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var fileName: String
        public var score: Double
        public var content: [OpenAI.RunStepDetailsToolCallsFileSearchResultObject.Content]?

        public init(fileId: String, fileName: String, score: Double, content: [OpenAI.RunStepDetailsToolCallsFileSearchResultObject.Content]? = nil) {
            self.fileId = fileId
            self.fileName = fileName
            self.score = score
            self.content = content
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsFileSearchResultObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var text: String?

        public init(type: String? = nil, text: String? = nil) {
            self.type = type
            self.text = text
        }
    }
}
