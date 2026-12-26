public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolReferenceEntryParam: Hashable, Sendable, JSON.Coded {
        public var reference: OpenAI.BetaConfigurationToolRef

        public init(reference: OpenAI.BetaConfigurationToolRef) {
            self.reference = reference
        }
    }
}
