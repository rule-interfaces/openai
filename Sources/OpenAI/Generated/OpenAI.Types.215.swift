public import JSON

extension OpenAI {
    public enum BetaPromptCacheDiagnostics: Hashable, Sendable, JSON.Coded {
        indirect case betaPromptCacheMissDiagnosticsBody(OpenAI.BetaPromptCacheMissDiagnosticsBody)
        indirect case betaPromptCacheHitDiagnosticsBody(OpenAI.BetaPromptCacheHitDiagnosticsBody)
        indirect case betaPromptCacheComparisonResponseNotFoundDiagnosticsBody(OpenAI.BetaPromptCacheComparisonResponseNotFoundDiagnosticsBody)
        indirect case betaPromptCacheUnavailableDiagnosticsBody(OpenAI.BetaPromptCacheUnavailableDiagnosticsBody)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("cache_miss") { return .betaPromptCacheMissDiagnosticsBody(try OpenAI.BetaPromptCacheMissDiagnosticsBody.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("cache_hit") { return .betaPromptCacheHitDiagnosticsBody(try OpenAI.BetaPromptCacheHitDiagnosticsBody.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("comparison_response_not_found") {
                        return .betaPromptCacheComparisonResponseNotFoundDiagnosticsBody(try OpenAI.BetaPromptCacheComparisonResponseNotFoundDiagnosticsBody.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("unavailable") {
                        return .betaPromptCacheUnavailableDiagnosticsBody(try OpenAI.BetaPromptCacheUnavailableDiagnosticsBody.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaPromptCacheMissDiagnosticsBody(let value): try OpenAI.BetaPromptCacheMissDiagnosticsBody.coder.json(value)
                    case .betaPromptCacheHitDiagnosticsBody(let value): try OpenAI.BetaPromptCacheHitDiagnosticsBody.coder.json(value)
                    case .betaPromptCacheComparisonResponseNotFoundDiagnosticsBody(let value): try OpenAI.BetaPromptCacheComparisonResponseNotFoundDiagnosticsBody.coder.json(value)
                    case .betaPromptCacheUnavailableDiagnosticsBody(let value): try OpenAI.BetaPromptCacheUnavailableDiagnosticsBody.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
