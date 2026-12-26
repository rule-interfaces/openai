public import OpenAI_Types_1

extension OpenAI.Path.Organization.Project.Health {
    public struct Alerts: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project.Health {
    public var alerts: OpenAI.Path.Organization.Project.Health.Alerts { .init(contract: contract, projectId: projectId) }
}
