public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChoiceOptionParam: Hashable, Sendable, JSON.Coded {
        public var value: OpenAI.ChoiceValueParam
        public var description: String?

        public init(value: OpenAI.ChoiceValueParam, description: String? = nil) {
            self.value = value
            self.description = description
        }
    }
}
