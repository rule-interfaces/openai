public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResolvedImageOptions: Hashable, Sendable, JSON.Coded {
        public var contextCompression: OpenAI.BetaResolvedImageOptions.ContextCompression

        public init(contextCompression: OpenAI.BetaResolvedImageOptions.ContextCompression) {
            self.contextCompression = contextCompression
        }
    }
}

extension OpenAI.BetaResolvedImageOptions.ContextCompression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaResolvedImageOptions {
    public enum ContextCompression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
