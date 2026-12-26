public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolDefinitionEntryParam: Hashable, Sendable, JSON.Coded {
        public var definition: OpenAI.BetaConfigurationToolDefinition

        public init(definition: OpenAI.BetaConfigurationToolDefinition) {
            self.definition = definition
        }
    }
}
