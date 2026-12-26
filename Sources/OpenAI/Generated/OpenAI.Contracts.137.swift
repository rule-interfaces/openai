public import OpenAI_Types_1

extension OpenAI.Path {
    public struct Realtime: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var realtime: OpenAI.Path.Realtime { .init(contract: contract) }
}
