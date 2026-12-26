public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolDefinitionEntryParam: Hashable, Sendable, JSON.Coded {
        public var definition: OpenAI.ConfigurationToolDefinition

        public init(definition: OpenAI.ConfigurationToolDefinition) {
            self.definition = definition
        }
    }
}
