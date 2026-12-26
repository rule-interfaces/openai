public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSpecificWebSearchParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveSpecificWebSearchParam.TypeValue

        public init() {
            self.type = .webSearch
        }

        private init(type: OpenAI.LiveSpecificWebSearchParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveSpecificWebSearchParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveSpecificWebSearchParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch = "web_search"
    }
}
