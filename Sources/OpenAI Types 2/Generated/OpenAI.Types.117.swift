public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheBreakpointParam: Hashable, Sendable, JSON.Coded {
        public let mode: OpenAI.PromptCacheBreakpointParam.Mode
        public var ttl: OpenAI.PromptCacheBreakpointParam.Ttl?

        public init(ttl: OpenAI.PromptCacheBreakpointParam.Ttl? = nil) {
            self.ttl = ttl
            self.mode = .explicit
        }

        private init(mode: OpenAI.PromptCacheBreakpointParam.Mode, ttl: OpenAI.PromptCacheBreakpointParam.Ttl?) {
            self.mode = mode
            self.ttl = ttl
        }
    }
}

extension OpenAI.PromptCacheBreakpointParam.Mode {
    public var description: String { rawValue }
}

extension OpenAI.PromptCacheBreakpointParam.Ttl {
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

extension OpenAI.PromptCacheBreakpointParam {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case explicit
    }
}

extension OpenAI.PromptCacheBreakpointParam {
    public enum Ttl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _30M
        case _12H
        case other(String)
    }
}
