public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseToolUsage: Hashable, Sendable, JSON.Coded {
        public var imageGen: OpenAI.ImageGenToolUsage
        public var webSearch: OpenAI.WebSearchUsage

        public init(imageGen: OpenAI.ImageGenToolUsage, webSearch: OpenAI.WebSearchUsage) {
            self.imageGen = imageGen
            self.webSearch = webSearch
        }
    }
}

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

extension OpenAI.PromptCacheOptions {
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

extension OpenAI.PromptCacheOptions {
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

extension OpenAI {
    public enum PromptCacheDiagnostics: Hashable, Sendable, JSON.Coded {
        indirect case promptCacheMissDiagnosticsBody(OpenAI.PromptCacheMissDiagnosticsBody)
        indirect case promptCacheHitDiagnosticsBody(OpenAI.PromptCacheHitDiagnosticsBody)
        indirect case promptCacheComparisonResponseNotFoundDiagnosticsBody(OpenAI.PromptCacheComparisonResponseNotFoundDiagnosticsBody)
        indirect case promptCacheUnavailableDiagnosticsBody(OpenAI.PromptCacheUnavailableDiagnosticsBody)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("cache_miss") { return .promptCacheMissDiagnosticsBody(try OpenAI.PromptCacheMissDiagnosticsBody.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("cache_hit") { return .promptCacheHitDiagnosticsBody(try OpenAI.PromptCacheHitDiagnosticsBody.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("comparison_response_not_found") {
                        return .promptCacheComparisonResponseNotFoundDiagnosticsBody(try OpenAI.PromptCacheComparisonResponseNotFoundDiagnosticsBody.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("unavailable") {
                        return .promptCacheUnavailableDiagnosticsBody(try OpenAI.PromptCacheUnavailableDiagnosticsBody.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .promptCacheMissDiagnosticsBody(let value): try OpenAI.PromptCacheMissDiagnosticsBody.coder.json(value)
                    case .promptCacheHitDiagnosticsBody(let value): try OpenAI.PromptCacheHitDiagnosticsBody.coder.json(value)
                    case .promptCacheComparisonResponseNotFoundDiagnosticsBody(let value): try OpenAI.PromptCacheComparisonResponseNotFoundDiagnosticsBody.coder.json(value)
                    case .promptCacheUnavailableDiagnosticsBody(let value): try OpenAI.PromptCacheUnavailableDiagnosticsBody.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
