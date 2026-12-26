public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveFileSearchToolInputParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveFileSearchToolInputParam.TypeValue

        public init() {
            self.type = .fileSearch
        }

        private init(type: OpenAI.LiveFileSearchToolInputParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveFileSearchToolInputParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveFileSearchToolInputParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearch = "file_search"
    }
}
