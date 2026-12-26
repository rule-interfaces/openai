public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSpendLimitParams: Hashable, Sendable, JSON.Coded {
        public var thresholdAmount: Int64
        public let currency: OpenAI.CreateSpendLimitParams.Currency
        public let interval: OpenAI.CreateSpendLimitParams.Interval

        public init(thresholdAmount: Int64) {
            self.thresholdAmount = thresholdAmount
            self.currency = .usd
            self.interval = .month
        }

        private init(thresholdAmount: Int64, currency: OpenAI.CreateSpendLimitParams.Currency, interval: OpenAI.CreateSpendLimitParams.Interval) {
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
        }
    }
}

extension OpenAI.CreateSpendLimitParams.Currency {
    public var description: String { rawValue }
}

extension OpenAI.CreateSpendLimitParams.Interval {
    public var description: String { rawValue }
}

extension OpenAI.CreateSpendLimitParams {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd = "USD"
    }
}

extension OpenAI.CreateSpendLimitParams {
    public enum Interval: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case month
    }
}
