public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization.Project {
    public struct DataRetention: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var dataRetention: OpenAI.Path.Organization.Project.DataRetention { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.DataRetention {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectDataRetention { try await self.contract.organization.projects.dataRetention.get(projectId: self.projectId) }

    public func update(retentionType: OpenAIContracts1.Organization.Projects.DataRetention.Request.Update.RetentionType) async throws(OpenAI.Failure) -> OpenAI.ProjectDataRetention {
        try await self.contract.organization.projects.dataRetention.update(projectId: self.projectId, OpenAIContracts1.Organization.Projects.DataRetention.Request.Update(retentionType: retentionType))
    }
}
