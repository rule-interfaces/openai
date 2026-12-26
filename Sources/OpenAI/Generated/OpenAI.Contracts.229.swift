public import OpenAI_Types_1

extension OpenAI.Path.Project {
    public struct Groups: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Project {
    public var groups: OpenAI.Path.Project.Groups { .init(contract: contract, projectId: projectId) }
}
