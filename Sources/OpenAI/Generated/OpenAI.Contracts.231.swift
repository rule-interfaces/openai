public import OpenAI_Types_1

extension OpenAI.Path.Project {
    public struct Users: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Project {
    public var users: OpenAI.Path.Project.Users { .init(contract: contract, projectId: projectId) }
}
