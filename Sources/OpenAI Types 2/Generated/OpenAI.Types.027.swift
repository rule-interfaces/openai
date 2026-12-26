public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateProjectKeySpendLimitParams: Hashable, Sendable, JSON.Coded {
        public var thresholdAmount: Int64
        public let currency: OpenAI.UpdateProjectKeySpendLimitParams.Currency
        public let interval: OpenAI.UpdateProjectKeySpendLimitParams.Interval

        public init(thresholdAmount: Int64) {
            self.thresholdAmount = thresholdAmount
            self.currency = .usd
            self.interval = .month
        }

        private init(thresholdAmount: Int64, currency: OpenAI.UpdateProjectKeySpendLimitParams.Currency, interval: OpenAI.UpdateProjectKeySpendLimitParams.Interval) {
            self.thresholdAmount = thresholdAmount
            self.currency = currency
            self.interval = interval
        }
    }
}

extension OpenAI.UpdateProjectKeySpendLimitParams.Currency {
    public var description: String { rawValue }
}

extension OpenAI.UpdateProjectKeySpendLimitParams.Interval {
    public var description: String { rawValue }
}

extension OpenAI.UpdateProjectKeySpendLimitParams {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd = "USD"
    }
}

extension OpenAI.UpdateProjectKeySpendLimitParams {
    public enum Interval: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case month
    }
}
