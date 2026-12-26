public import OpenAI_Types_1

extension OpenAI.Path {
    public struct Project: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path {
    public func project(_ projectId: String) -> OpenAI.Path.Project { .init(contract: contract, projectId: projectId) }
}
