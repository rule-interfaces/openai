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

extension OpenAI.BetaImageGenToolCallModerationDetails.ModerationStage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "input": .input
            case "output": .output
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .input: "input"
        case .output: "output"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaImageGenToolCallModerationDetails {
    public enum ModerationStage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case input
        case output
        case unknown
        case other(String)
    }
}
