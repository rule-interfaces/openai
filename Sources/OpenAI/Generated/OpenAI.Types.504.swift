public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartRefusal: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var refusal: String

        public init(type: String, refusal: String) {
            self.type = type
            self.refusal = refusal
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var button: OpenAI.ClickParam.Button
        public var x: Int64
        public var y: Int64
        public var keys: [String]?

        public init(type: String, button: OpenAI.ClickParam.Button, x: Int64, y: Int64, keys: [String]? = nil) {
            self.type = type
            self.button = button
            self.x = x
            self.y = y
            self.keys = keys
        }
    }
}

extension OpenAI.ClickParam {
    public enum Button: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case left
        case right
        case wheel
        case back
        case forward
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "left": .left
                case "right": .right
                case "wheel": .wheel
                case "back": .back
                case "forward": .forward
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .left: "left"
            case .right: "right"
            case .wheel: "wheel"
            case .back: "back"
            case .forward: "forward"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoubleClickAction: Hashable, Sendable, JSON.Coded {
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
    public struct DragParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var path: [OpenAI.CoordParam]
        public var keys: [String]?

        public init(type: String, path: [OpenAI.CoordParam], keys: [String]? = nil) {
            self.type = type
            self.path = path
            self.keys = keys
        }
    }
}
