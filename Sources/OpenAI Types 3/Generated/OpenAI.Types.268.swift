public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChoiceProbabilityResource: Hashable, Sendable, JSON.Coded {
        public var value: OpenAI.ChoiceValueResource
        public var probability: Double

        public init(value: OpenAI.ChoiceValueResource, probability: Double) {
            self.value = value
            self.probability = probability
        }
    }
}
