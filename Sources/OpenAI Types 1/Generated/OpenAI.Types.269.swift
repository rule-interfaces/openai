public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeySpendLimitEnforcementBody: Hashable, Sendable, JSON.Coded {
        public var status: OpenAI.ApiKeySpendLimitEnforcementBody.Status

        public init(status: OpenAI.ApiKeySpendLimitEnforcementBody.Status) {
            self.status = status
        }
    }
}

extension OpenAI.ApiKeySpendLimitEnforcementBody.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inactive": .inactive
            case "enforcing": .enforcing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inactive: "inactive"
        case .enforcing: "enforcing"
        case .other(let value): value
        }
    }
}

extension OpenAI.ApiKeySpendLimitEnforcementBody {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inactive
        case enforcing
        case other(String)
    }
}
