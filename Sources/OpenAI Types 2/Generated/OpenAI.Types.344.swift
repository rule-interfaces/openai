public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveWebSearchToolInputParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveWebSearchToolInputParam.TypeValue

        public init() {
            self.type = .webSearch
        }

        private init(type: OpenAI.LiveWebSearchToolInputParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveWebSearchToolInputParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveWebSearchToolInputParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch = "web_search"
    }
}
