public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization.Project {
    public struct TextWatermarking: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var textWatermarking: OpenAI.Path.Organization.Project.TextWatermarking { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.TextWatermarking {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectTextWatermarkingResource { try await self.contract.organization.projects.textWatermarking.get(projectId: self.projectId) }

    public func update(
        enabledModelIds: [String]? = nil,
        source: OpenAIContracts1.Organization.Projects.TextWatermarking.Request.Update.Source? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ProjectTextWatermarkingResource {
        try await self.contract.organization.projects.textWatermarking.update(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.TextWatermarking.Request.Update(enabledModelIds: enabledModelIds, source: source)
        )
    }
}
