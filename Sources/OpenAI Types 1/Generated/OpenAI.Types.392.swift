public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaScrollParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaScrollParam.TypeValue
        public var x: Int64
        public var y: Int64
        public var scrollX: Int64
        public var scrollY: Int64
        public var keys: [String]?

        public init(x: Int64, y: Int64, scrollX: Int64, scrollY: Int64, keys: [String]? = nil) {
            self.x = x
            self.y = y
            self.scrollX = scrollX
            self.scrollY = scrollY
            self.keys = keys
            self.type = .scroll
        }

        private init(type: OpenAI.BetaScrollParam.TypeValue, x: Int64, y: Int64, scrollX: Int64, scrollY: Int64, keys: [String]?) {
            self.type = type
            self.x = x
            self.y = y
            self.scrollX = scrollX
            self.scrollY = scrollY
            self.keys = keys
        }
    }
}

extension OpenAI.BetaScrollParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaScrollParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scroll
    }
}
