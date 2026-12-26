public import OpenAI_Types

extension OpenAI.Path.Organization {
    public struct Usage: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var usage: OpenAI.Path.Organization.Usage { .init(contract: contract) }
}
