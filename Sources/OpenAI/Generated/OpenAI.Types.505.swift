public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyPressAction: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var keys: [String]

        public init(type: String, keys: [String]) {
            self.type = type
            self.keys = keys
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MoveParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var x: Int64
        public var y: Int64
        public var keys: [String]?

        public init(type: String, x: Int64, y: Int64, keys: [String]? = nil) {
            self.type = type
            self.x = x
            self.y = y
            self.keys = keys
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenshotParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScrollParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var x: Int64
        public var y: Int64
        public var scrollX: Int64
        public var scrollY: Int64
        public var keys: [String]?

        public init(type: String, x: Int64, y: Int64, scrollX: Int64, scrollY: Int64, keys: [String]? = nil) {
            self.type = type
            self.x = x
            self.y = y
            self.scrollX = scrollX
            self.scrollY = scrollY
            self.keys = keys
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
