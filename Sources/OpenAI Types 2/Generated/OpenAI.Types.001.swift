public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheOptionsParam: Hashable, Sendable, JSON.Coded {
        public var ttl: String?
        public var mode: OpenAI.PromptCacheOptionsParam.Mode?

        public init(ttl: String? = nil, mode: OpenAI.PromptCacheOptionsParam.Mode? = nil) {
            self.ttl = ttl
            self.mode = mode
        }
    }
}

extension OpenAI.PromptCacheOptionsParam.Mode {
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

extension OpenAI.PromptCacheOptionsParam {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case implicit
        case explicit
        case other(String)
    }
}
