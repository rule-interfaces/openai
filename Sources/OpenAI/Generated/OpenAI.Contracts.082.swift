public import OpenAI_Types_1

extension OpenAI.Path.Organization {
    public struct Health: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var health: OpenAI.Path.Organization.Health { .init(contract: contract) }
}
