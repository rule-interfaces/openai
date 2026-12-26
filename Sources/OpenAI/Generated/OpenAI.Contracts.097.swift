import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Organization {
    public struct Project: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization {
    public func project(_ projectId: String) -> OpenAI.Path.Organization.Project { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project {
    public func get() async throws(OpenAI.Failure) -> OpenAI.Project { try await self.contract.organization.projects.get(projectId: self.projectId) }

    public func update(
        accessPrograms: OpenAI.UpdateProjectAccessProgramsParam? = nil,
        name: String? = nil,
        externalKeyId: String? = nil,
        geography: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.Project {
        try await self.contract.organization.projects.update(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.Request.Update(accessPrograms: accessPrograms, name: name, externalKeyId: externalKeyId, geography: geography)
        )
    }

    public func archive() async throws(OpenAI.Failure) -> OpenAI.Project { try await self.contract.organization.projects.archive(projectId: self.projectId) }
}
