public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeySpendLimitBody: Hashable, Sendable, JSON.Coded {
        public var thresholdAmount: Int64
        public let currency: OpenAI.ApiKeySpendLimitBody.Currency
        public let interval: OpenAI.ApiKeySpendLimitBody.Interval
        public var enforcement: OpenAI.ApiKeySpendLimitEnforcementBody

        public init(thresholdAmount: Int64, enforcement: OpenAI.ApiKeySpendLimitEnforcementBody) {
            self.thresholdAmount = thresholdAmount
            self.enforcement = enforcement
            self.currency = .usd
            self.interval = .month
        }

        private init(thresholdAmount: Int64, currency: OpenAI.ApiKeySpendLimitBody.Currency, interval: OpenAI.ApiKeySpendLimitBody.Interval, enforcement: OpenAI.ApiKeySpendLimitEnforcementBody) {
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
            self.enforcement = enforcement
        }
    }
}

extension OpenAI.ApiKeySpendLimitBody.Currency {
    public var description: String { rawValue }
}

extension OpenAI.ApiKeySpendLimitBody.Interval {
    public var description: String { rawValue }
}

extension OpenAI.ApiKeySpendLimitBody {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd = "USD"
    }
}

extension OpenAI.ApiKeySpendLimitBody {
    public enum Interval: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case month
    }
}
