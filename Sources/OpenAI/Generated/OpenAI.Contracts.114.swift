public import OpenAI_Types

extension OpenAI.Path.Organization.Project {
    public struct Health: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var health: OpenAI.Path.Organization.Project.Health { .init(contract: contract, projectId: projectId) }
}
