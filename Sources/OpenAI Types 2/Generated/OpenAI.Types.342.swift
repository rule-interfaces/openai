public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDelegationTextInputParam: Hashable, Sendable, JSON.Coded {
        public var verbosity: OpenAI.LiveDelegationTextInputParam.Verbosity?

        public init(verbosity: OpenAI.LiveDelegationTextInputParam.Verbosity? = nil) {
            self.verbosity = verbosity
        }
    }
}

extension OpenAI.LiveDelegationTextInputParam.Verbosity {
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

extension OpenAI.LiveDelegationTextInputParam {
    public enum Verbosity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
