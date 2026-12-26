public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSpecificCustomToolParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveSpecificCustomToolParam.TypeValue
        public var name: String

        public init(name: String) {
            self.name = name
            self.type = .custom
        }

        private init(type: OpenAI.LiveSpecificCustomToolParam.TypeValue, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension OpenAI.LiveSpecificCustomToolParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveSpecificCustomToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
