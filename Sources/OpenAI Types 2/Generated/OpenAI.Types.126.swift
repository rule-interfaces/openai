public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheOptions: Hashable, Sendable, JSON.Coded {
        public var ttl: OpenAI.PromptCacheOptions.Ttl
        public var mode: OpenAI.PromptCacheOptions.Mode
        public var comparisonResponseId: String?

        public init(ttl: OpenAI.PromptCacheOptions.Ttl, mode: OpenAI.PromptCacheOptions.Mode, comparisonResponseId: String? = nil) {
            self.ttl = ttl
            self.mode = mode
            self.comparisonResponseId = comparisonResponseId
        }
    }
}

extension OpenAI.PromptCacheOptions.Ttl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "30m": ._30M
            case "12h": ._12H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._30M: "30m"
        case ._12H: "12h"
        case .other(let value): value
        }
    }
}

extension OpenAI.PromptCacheOptions.Mode {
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

extension OpenAI.PromptCacheOptions {
    public enum Ttl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _30M
        case _12H
        case other(String)
    }
}

extension OpenAI.PromptCacheOptions {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case implicit
        case explicit
        case other(String)
    }
}
