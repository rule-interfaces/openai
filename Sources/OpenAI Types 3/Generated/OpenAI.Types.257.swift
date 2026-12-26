public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DragParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.DragParam.TypeValue
        public var path: [OpenAI.CoordParam]
        public var keys: [String]?

        public init(path: [OpenAI.CoordParam], keys: [String]? = nil) {
            self.path = path
            self.keys = keys
            self.type = .drag
        }

        private init(type: OpenAI.DragParam.TypeValue, path: [OpenAI.CoordParam], keys: [String]?) {
            self.type = type
            self.path = path
            self.keys = keys
        }
    }
}

extension OpenAI.DragParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DragParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case drag
    }
}
