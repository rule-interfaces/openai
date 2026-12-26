public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMoveParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaMoveParam.TypeValue
        public var x: Int64
        public var y: Int64
        public var keys: [String]?

        public init(x: Int64, y: Int64, keys: [String]? = nil) {
            self.x = x
            self.y = y
            self.keys = keys
            self.type = .move
        }

        private init(type: OpenAI.BetaMoveParam.TypeValue, x: Int64, y: Int64, keys: [String]?) {
            self.type = type
            self.x = x
            self.y = y
            self.keys = keys
        }
    }
}

extension OpenAI.BetaMoveParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaMoveParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case move
    }
}
