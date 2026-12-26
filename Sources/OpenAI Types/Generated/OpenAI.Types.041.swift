public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionResponse: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var answers: [OpenAI.AnswerResource]
        public var usage: OpenAI.ResponseUsageResource

        public init(model: String, answers: [OpenAI.AnswerResource], usage: OpenAI.ResponseUsageResource) {
            self.model = model
            self.answers = answers
            self.usage = usage
        }
    }
}
