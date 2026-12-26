public import OpenAI_Types_1

extension OpenAI.Path {
    public struct Audio: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var audio: OpenAI.Path.Audio { .init(contract: contract) }
}
