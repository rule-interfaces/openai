public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionsSettingsInputParam: Hashable, Sendable, JSON.Coded {
        public var questions: [OpenAI.LiveDecisionQuestion]
        public var model: String

        public init(questions: [OpenAI.LiveDecisionQuestion], model: String) {
            self.questions = questions
            self.model = model
        }
    }
}
