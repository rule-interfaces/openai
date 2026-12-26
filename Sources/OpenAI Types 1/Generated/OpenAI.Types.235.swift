public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaModerationConfigParam: Hashable, Sendable, JSON.Coded {
        public var mode: OpenAI.BetaModerationConfigParam.Mode

        public init(mode: OpenAI.BetaModerationConfigParam.Mode) {
            self.mode = mode
        }
    }
}

extension OpenAI.BetaModerationConfigParam.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "score": .score
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .score: "score"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaModerationConfigParam {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case score
        case block
        case other(String)
    }
}
