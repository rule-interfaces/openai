public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaImageGenToolCallModerationDetails: Hashable, Sendable, JSON.Coded {
        public var moderationStage: OpenAI.BetaImageGenToolCallModerationDetails.ModerationStage
        public var categories: [String]

        public init(moderationStage: OpenAI.BetaImageGenToolCallModerationDetails.ModerationStage, categories: [String]) {
            self.moderationStage = moderationStage
            self.categories = categories
        }
    }
}

extension OpenAI.BetaImageGenToolCallModerationDetails {
    public enum ModerationStage: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case input
        case output
        case unknown
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "input": .input
                case "output": .output
                case "unknown": .unknown
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .input: "input"
            case .output: "output"
            case .unknown: "unknown"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaClickParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var button: OpenAI.BetaClickParam.Button
        public var x: Int64
        public var y: Int64
        public var keys: [String]?

        public init(type: String, button: OpenAI.BetaClickParam.Button, x: Int64, y: Int64, keys: [String]? = nil) {
            self.type = type
            self.button = button
            self.x = x
            self.y = y
            self.keys = keys
        }
    }
}

extension OpenAI.BetaClickParam {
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
