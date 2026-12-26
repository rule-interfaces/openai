public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomeParams: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var input: OpenAI.OutcomeInput
        public var maxIterations: Int64

        public init(model: String, input: OpenAI.OutcomeInput, maxIterations: Int64) {
            self.model = model
            self.input = input
            self.maxIterations = maxIterations
        }
    }
}
