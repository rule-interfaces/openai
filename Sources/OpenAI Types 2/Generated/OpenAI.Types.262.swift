public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationConfigParam: Hashable, Sendable, JSON.Coded {
        public var mode: OpenAI.ModerationConfigParam.Mode

        public init(mode: OpenAI.ModerationConfigParam.Mode) {
            self.mode = mode
        }
    }
}

extension OpenAI.ModerationConfigParam.Mode {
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

extension OpenAI.ModerationConfigParam {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case score
        case block
        case other(String)
    }
}
