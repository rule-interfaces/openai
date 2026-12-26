public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationCostAmountModel: Hashable, Sendable, JSON.Coded {
        public var value: Double
        public var currency: String

        public init(value: Double, currency: String) {
            self.value = value
            self.currency = currency
        }
    }
}
