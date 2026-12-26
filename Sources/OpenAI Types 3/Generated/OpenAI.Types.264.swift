public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceOptions: Hashable, Sendable, JSON.Coded {
        public var toolChoice: OpenAI.ToolChoice?
        public var model: String?

        public init(toolChoice: OpenAI.ToolChoice? = nil, model: String? = nil) {
            self.toolChoice = toolChoice
            self.model = model
        }
    }
}
