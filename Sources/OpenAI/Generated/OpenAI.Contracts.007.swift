public import OpenAI_Types

extension OpenAI.Path {
    public struct Audio: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var audio: OpenAI.Path.Audio { .init(contract: contract) }
}
