public import OpenAI_Types_1

extension OpenAI.Path.Realtime {
    public struct Translations: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Realtime {
    public var translations: OpenAI.Path.Realtime.Translations { .init(contract: contract) }
}
