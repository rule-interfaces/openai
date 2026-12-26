public import OpenAI_Types_1

extension OpenAI.Path {
    public struct Safety: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var safety: OpenAI.Path.Safety { .init(contract: contract) }
}
