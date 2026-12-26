public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponsePromptCacheOptionsParam: Hashable, Sendable, JSON.Coded {
        public var ttl: OpenAI.ResponsePromptCacheOptionsParam.Ttl?
        public var mode: OpenAI.ResponsePromptCacheOptionsParam.Mode?
        public var prewarm: Bool?
        public var comparisonResponseId: String?

        public init(ttl: OpenAI.ResponsePromptCacheOptionsParam.Ttl? = nil, mode: OpenAI.ResponsePromptCacheOptionsParam.Mode? = nil, prewarm: Bool? = nil, comparisonResponseId: String? = nil) {
            self.ttl = ttl
            self.mode = mode
            self.prewarm = prewarm
            self.comparisonResponseId = comparisonResponseId
        }
    }
}

extension OpenAI.ResponsePromptCacheOptionsParam.Ttl {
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

extension OpenAI.ResponsePromptCacheOptionsParam.Mode {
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

extension OpenAI.ResponsePromptCacheOptionsParam {
    public enum Ttl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _30M
        case _12H
        case other(String)
    }
}

extension OpenAI.ResponsePromptCacheOptionsParam {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case implicit
        case explicit
        case other(String)
    }
}
