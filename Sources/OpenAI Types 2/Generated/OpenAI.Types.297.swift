public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreSearchResultContentObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.VectorStoreSearchResultContentObject.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(type: OpenAI.VectorStoreSearchResultContentObject.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.VectorStoreSearchResultContentObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VectorStoreSearchResultContentObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
