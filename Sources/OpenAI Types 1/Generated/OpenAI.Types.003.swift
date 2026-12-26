public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageOptionsParam: Hashable, Sendable, JSON.Coded {
        public var contextCompression: OpenAI.ImageOptionsParam.ContextCompression?

        public init(contextCompression: OpenAI.ImageOptionsParam.ContextCompression? = nil) {
            self.contextCompression = contextCompression
        }
    }
}

extension OpenAI.ImageOptionsParam.ContextCompression {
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

extension OpenAI.ImageOptionsParam {
    public enum ContextCompression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case enabled
        case disabled
        case other(String)
    }
}
