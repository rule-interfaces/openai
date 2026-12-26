public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaImageOptionsParam: Hashable, Sendable, JSON.Coded {
        public var contextCompression: OpenAI.BetaImageOptionsParam.ContextCompression?

        public init(contextCompression: OpenAI.BetaImageOptionsParam.ContextCompression? = nil) {
            self.contextCompression = contextCompression
        }
    }
}

extension OpenAI.BetaImageOptionsParam.ContextCompression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaImageOptionsParam {
    public enum ContextCompression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case enabled
        case disabled
        case other(String)
    }
}
