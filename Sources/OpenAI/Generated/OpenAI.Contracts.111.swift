import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Organization.Project {
    public struct SpendLimit: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var spendLimit: OpenAI.Path.Organization.Project.SpendLimit { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.SpendLimit {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectSpendLimitResource { try await self.contract.organization.projects.spendLimit.get(projectId: self.projectId) }

    public func update(thresholdAmount: Int64, notificationChannel: OpenAI.SpendLimitEmailNotificationChannelParams? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendLimitResource {
        try await self.contract.organization.projects.spendLimit.update(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.SpendLimit.Request.Update(thresholdAmount: thresholdAmount, notificationChannel: notificationChannel)
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.ProjectSpendLimitDeletedResource { try await self.contract.organization.projects.spendLimit.delete(projectId: self.projectId) }
}
