public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaDoubleClickAction: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaDoubleClickAction.TypeValue
        public var x: Int64
        public var y: Int64
        public var keys: [String]?

        public init(x: Int64, y: Int64, keys: [String]? = nil) {
            self.x = x
            self.y = y
            self.keys = keys
            self.type = .doubleClick
        }

        private init(type: OpenAI.BetaDoubleClickAction.TypeValue, x: Int64, y: Int64, keys: [String]?) {
            self.type = type
            self.x = x
            self.y = y
            self.keys = keys
        }
    }
}

extension OpenAI.BetaDoubleClickAction.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaDoubleClickAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case doubleClick = "double_click"
    }
}
