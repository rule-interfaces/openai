public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextResource: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.TextFormatResource
        public var verbosity: OpenAI.TextResource.Verbosity

        public init(format: OpenAI.TextFormatResource, verbosity: OpenAI.TextResource.Verbosity) {
            self.format = format
            self.verbosity = verbosity
        }
    }
}

extension OpenAI.TextResource.Verbosity {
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

extension OpenAI.TextResource {
    public enum Verbosity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
