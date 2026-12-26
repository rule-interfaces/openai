public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSpecificFileSearchParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveSpecificFileSearchParam.TypeValue

        public init() {
            self.type = .fileSearch
        }

        private init(type: OpenAI.LiveSpecificFileSearchParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveSpecificFileSearchParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveSpecificFileSearchParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearch = "file_search"
    }
}
