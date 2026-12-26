public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SvgParam: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var reasoning: OpenAI.SvgReasoningParam?

        public init(model: String? = nil, reasoning: OpenAI.SvgReasoningParam? = nil) {
            self.model = model
            self.reasoning = reasoning
        }
    }
}
