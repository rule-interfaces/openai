public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaPromptCacheOptionsParam: Hashable, Sendable, JSON.Coded {
        public var ttl: String?
        public var mode: OpenAI.BetaPromptCacheOptionsParam.Mode?

        public init(ttl: String? = nil, mode: OpenAI.BetaPromptCacheOptionsParam.Mode? = nil) {
            self.ttl = ttl
            self.mode = mode
        }
    }
}

extension OpenAI.BetaPromptCacheOptionsParam.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "implicit": .implicit
            case "explicit": .explicit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .implicit: "implicit"
        case .explicit: "explicit"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaPromptCacheOptionsParam {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case implicit
        case explicit
        case other(String)
    }
}
