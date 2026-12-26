public import OpenAI_Types_1

extension OpenAI.Path.Project {
    public struct Group: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let groupId: String
    }
}

extension OpenAI.Path.Project {
    public func group(_ groupId: String) -> OpenAI.Path.Project.Group { .init(contract: contract, projectId: projectId, groupId: groupId) }
}
