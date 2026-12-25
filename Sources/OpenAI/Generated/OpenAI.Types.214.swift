public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseToolUsage: Hashable, Sendable, JSON.Coded {
        public var imageGen: OpenAI.BetaImageGenToolUsage
        public var webSearch: OpenAI.BetaWebSearchUsage

        public init(imageGen: OpenAI.BetaImageGenToolUsage, webSearch: OpenAI.BetaWebSearchUsage) {
            self.imageGen = imageGen
            self.webSearch = webSearch
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaPromptCacheOptions: Hashable, Sendable, JSON.Coded {
        public var ttl: OpenAI.BetaPromptCacheOptions.Ttl
        public var mode: OpenAI.BetaPromptCacheOptions.Mode
        public var comparisonResponseId: String?

        public init(ttl: OpenAI.BetaPromptCacheOptions.Ttl, mode: OpenAI.BetaPromptCacheOptions.Mode, comparisonResponseId: String? = nil) {
            self.ttl = ttl
            self.mode = mode
            self.comparisonResponseId = comparisonResponseId
        }
    }
}

extension OpenAI.BetaPromptCacheOptions {
    public enum Ttl: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case _30M
        case _12H
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "30m": ._30M
                case "12h": ._12H
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case ._30M: "30m"
            case ._12H: "12h"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.BetaPromptCacheOptions {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case implicit
        case explicit
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "implicit": .implicit
                case "explicit": .explicit
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .implicit: "implicit"
            case .explicit: "explicit"
            case .other(let value): value
            }
        }
    }
}
