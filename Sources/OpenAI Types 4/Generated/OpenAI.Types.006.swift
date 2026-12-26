public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseTextParam: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.BetaTextResponseFormatConfiguration?
        public var verbosity: OpenAI.BetaResponseTextParam.Verbosity?

        public init(format: OpenAI.BetaTextResponseFormatConfiguration? = nil, verbosity: OpenAI.BetaResponseTextParam.Verbosity? = nil) {
            self.format = format
            self.verbosity = verbosity
        }
    }
}

extension OpenAI.BetaResponseTextParam.Verbosity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaResponseTextParam {
    public enum Verbosity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
