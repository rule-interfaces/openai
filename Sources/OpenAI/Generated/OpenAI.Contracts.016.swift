public import OpenAI_Types_1

extension OpenAI.Path {
    public struct Chat: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var chat: OpenAI.Path.Chat { .init(contract: contract) }
}
