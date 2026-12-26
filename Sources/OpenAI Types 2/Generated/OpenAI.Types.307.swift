public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionBudgetPercentageSpendControlResource: Hashable, Sendable, JSON.Coded {
        public let currency: OpenAI.SessionBudgetPercentageSpendControlResource.Currency
        public var limit: Int64

        public init(limit: Int64) {
            self.limit = limit
            self.currency = .usd
        }

        private init(currency: OpenAI.SessionBudgetPercentageSpendControlResource.Currency, limit: Int64) {
            self.currency = currency
            self.limit = limit
        }
    }
}

extension OpenAI.SessionBudgetPercentageSpendControlResource.Currency {
    public var description: String { rawValue }
}

extension OpenAI.SessionBudgetPercentageSpendControlResource {
    public enum Currency: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usd
    }
}
