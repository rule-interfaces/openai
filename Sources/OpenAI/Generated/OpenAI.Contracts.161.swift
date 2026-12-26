public import OpenAI_Types_1

extension OpenAI.Path {
    public struct Chatkit: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var chatkit: OpenAI.Path.Chatkit { .init(contract: contract) }
}
