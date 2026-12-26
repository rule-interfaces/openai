public import OpenAI_Types

extension OpenAI.Path.Project {
    public struct Users: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Project {
    public var users: OpenAI.Path.Project.Users { .init(contract: contract, projectId: projectId) }
}
