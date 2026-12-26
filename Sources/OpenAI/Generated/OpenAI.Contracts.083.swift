public import OpenAI_Types

extension OpenAI.Path.Organization.Health {
    public struct Alerts: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization.Health {
    public var alerts: OpenAI.Path.Organization.Health.Alerts { .init(contract: contract) }
}
