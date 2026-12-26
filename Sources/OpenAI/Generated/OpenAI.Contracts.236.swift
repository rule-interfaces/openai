public import OpenAI_Types_1

extension OpenAI.Path.Project {
    public struct User: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let userId: String
    }
}

extension OpenAI.Path.Project {
    public func user(_ userId: String) -> OpenAI.Path.Project.User { .init(contract: contract, projectId: projectId, userId: userId) }
}
