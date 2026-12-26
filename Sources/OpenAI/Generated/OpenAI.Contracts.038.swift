public import OpenAI_Types

extension OpenAI.Path {
    public struct Images: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var images: OpenAI.Path.Images { .init(contract: contract) }
}
