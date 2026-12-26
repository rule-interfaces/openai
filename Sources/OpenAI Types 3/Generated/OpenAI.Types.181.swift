public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaSvgParam: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var reasoning: OpenAI.BetaSvgReasoningParam?

        public init(model: String? = nil, reasoning: OpenAI.BetaSvgReasoningParam? = nil) {
            self.model = model
            self.reasoning = reasoning
        }
    }
}
