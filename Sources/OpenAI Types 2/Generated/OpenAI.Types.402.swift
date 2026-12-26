public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDeltaStepDetailsToolCallsFileSearchObject: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public let type: OpenAI.RunStepDeltaStepDetailsToolCallsFileSearchObject.TypeValue
        public var fileSearch: JSON
        public var id: String?

        public init(index: Int64, fileSearch: JSON, id: String? = nil) {
            self.index = index
            self.fileSearch = fileSearch
            self.id = id
            self.type = .fileSearch
        }

        private init(index: Int64, type: OpenAI.RunStepDeltaStepDetailsToolCallsFileSearchObject.TypeValue, fileSearch: JSON, id: String?) {
            self.index = index
            self.type = type
            self.fileSearch = fileSearch
            self.id = id
        }
    }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsFileSearchObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDeltaStepDetailsToolCallsFileSearchObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearch = "file_search"
    }
}
