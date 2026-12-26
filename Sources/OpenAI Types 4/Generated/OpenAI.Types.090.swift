public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum PromptCacheDiagnostics: Hashable, Sendable, JSON.Coded {
        indirect case promptCacheMissDiagnosticsBody(OpenAI.PromptCacheMissDiagnosticsBody)
        indirect case promptCacheHitDiagnosticsBody(OpenAI.PromptCacheHitDiagnosticsBody)
        indirect case promptCacheComparisonResponseNotFoundDiagnosticsBody(OpenAI.PromptCacheComparisonResponseNotFoundDiagnosticsBody)
        indirect case promptCacheUnavailableDiagnosticsBody(OpenAI.PromptCacheUnavailableDiagnosticsBody)
        case other(JSON)
    }
}

extension OpenAI.PromptCacheDiagnostics {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("cache_miss") { return .promptCacheMissDiagnosticsBody(try OpenAI.PromptCacheMissDiagnosticsBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cache_hit") { return .promptCacheHitDiagnosticsBody(try OpenAI.PromptCacheHitDiagnosticsBody.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("comparison_response_not_found") {
                    return .promptCacheComparisonResponseNotFoundDiagnosticsBody(try OpenAI.PromptCacheComparisonResponseNotFoundDiagnosticsBody.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("unavailable") { return .promptCacheUnavailableDiagnosticsBody(try OpenAI.PromptCacheUnavailableDiagnosticsBody.coder.parse(json: json)) }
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
