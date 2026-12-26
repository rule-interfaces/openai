public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantToolsFileSearchTypeOnly: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AssistantToolsFileSearchTypeOnly.TypeValue

        public init() {
            self.type = .fileSearch
        }

        private init(type: OpenAI.AssistantToolsFileSearchTypeOnly.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.AssistantToolsFileSearchTypeOnly.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AssistantToolsFileSearchTypeOnly {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearch = "file_search"
    }
}
