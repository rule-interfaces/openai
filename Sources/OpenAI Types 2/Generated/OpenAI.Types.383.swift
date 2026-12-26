public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScoreProbabilityResource: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var label: String
        public var probability: Double

        public init(value: Int64, label: String, probability: Double) {
            self.value = value
            self.label = label
            self.probability = probability
        }
    }
}
