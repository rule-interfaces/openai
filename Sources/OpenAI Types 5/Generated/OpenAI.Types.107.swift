public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionOutcomeResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var model: String
        public var input: OpenAI.OutcomeInputResource
        public var maxIterations: Int64
        public var remainingIterations: Int64

        public init(id: String, model: String, input: OpenAI.OutcomeInputResource, maxIterations: Int64, remainingIterations: Int64) {
            self.id = id
            self.model = model
            self.input = input
            self.maxIterations = maxIterations
            self.remainingIterations = remainingIterations
        }
    }
}
