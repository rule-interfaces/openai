public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheBreakpointConfig: Hashable, Sendable, JSON.Coded {
        public let mode: OpenAI.PromptCacheBreakpointConfig.Mode
        public var ttl: OpenAI.PromptCacheBreakpointConfig.Ttl?

        public init(ttl: OpenAI.PromptCacheBreakpointConfig.Ttl? = nil) {
            self.ttl = ttl
            self.mode = .explicit
        }

        private init(mode: OpenAI.PromptCacheBreakpointConfig.Mode, ttl: OpenAI.PromptCacheBreakpointConfig.Ttl?) {
            self.mode = mode
            self.ttl = ttl
        }
    }
}

extension OpenAI.PromptCacheBreakpointConfig.Mode {
    public var description: String { rawValue }
}

extension OpenAI.PromptCacheBreakpointConfig.Ttl {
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

extension OpenAI.PromptCacheBreakpointConfig {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case explicit
    }
}

extension OpenAI.PromptCacheBreakpointConfig {
    public enum Ttl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _30M
        case _12H
        case other(String)
    }
}
