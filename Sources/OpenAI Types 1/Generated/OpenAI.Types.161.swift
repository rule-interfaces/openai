public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EffectiveApiKeyExpiryLimit: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var source: OpenAI.EffectiveApiKeyExpiryLimit.Source

        public init(value: Int64, source: OpenAI.EffectiveApiKeyExpiryLimit.Source) {
            self.value = value
            self.source = source
        }
    }
}

extension OpenAI.EffectiveApiKeyExpiryLimit.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "project": .project
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .project: "project"
        case .other(let value): value
        }
    }
}

extension OpenAI.EffectiveApiKeyExpiryLimit {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case project
        case other(String)
    }
}
