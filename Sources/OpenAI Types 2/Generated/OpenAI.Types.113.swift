public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolvedImageOptions: Hashable, Sendable, JSON.Coded {
        public var contextCompression: OpenAI.ResolvedImageOptions.ContextCompression

        public init(contextCompression: OpenAI.ResolvedImageOptions.ContextCompression) {
            self.contextCompression = contextCompression
        }
    }
}

extension OpenAI.ResolvedImageOptions.ContextCompression {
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

extension OpenAI.ResolvedImageOptions {
    public enum ContextCompression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
