public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoveParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MoveParam.TypeValue
        public var x: Int64
        public var y: Int64
        public var keys: [String]?

        public init(x: Int64, y: Int64, keys: [String]? = nil) {
            self.x = x
            self.y = y
            self.keys = keys
            self.type = .move
        }

        private init(type: OpenAI.MoveParam.TypeValue, x: Int64, y: Int64, keys: [String]?) {
            self.type = type
            self.x = x
            self.y = y
            self.keys = keys
        }
    }
}

extension OpenAI.MoveParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MoveParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case move
    }
}
