public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveToolSearchToolInputParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveToolSearchToolInputParam.TypeValue

        public init() {
            self.type = .toolSearch
        }

        private init(type: OpenAI.LiveToolSearchToolInputParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveToolSearchToolInputParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveToolSearchToolInputParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearch = "tool_search"
    }
}
