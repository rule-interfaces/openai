public import OpenAI_Types

extension OpenAI.Path {
    public struct Chatkit: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var chatkit: OpenAI.Path.Chatkit { .init(contract: contract) }
}
