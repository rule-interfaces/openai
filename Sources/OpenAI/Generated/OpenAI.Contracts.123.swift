import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Organization.Project {
    public struct Alert: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let alertId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public func alert(_ alertId: String) -> OpenAI.Path.Organization.Project.Alert { .init(contract: contract, projectId: projectId, alertId: alertId) }
}

extension OpenAI.Path.Organization.Project.Alert {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlert { try await self.contract.organization.projects.spendAlerts.get(projectId: self.projectId, alertId: self.alertId) }

    public func update(thresholdAmount: Int64, notificationChannel: OpenAI.SpendAlertNotificationChannel) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlert {
        try await self.contract.organization.projects.spendAlerts.update(
            projectId: self.projectId,
            alertId: self.alertId,
            OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Update(thresholdAmount: thresholdAmount, notificationChannel: notificationChannel)
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlertDeletedResource {
        try await self.contract.organization.projects.spendAlerts.delete(projectId: self.projectId, alertId: self.alertId)
    }
}
