import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Organization.Project.Health {
    public struct Alert: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let alertId: String
    }
}

extension OpenAI.Path.Organization.Project.Health {
    public func alert(_ alertId: String) -> OpenAI.Path.Organization.Project.Health.Alert { .init(contract: contract, projectId: projectId, alertId: alertId) }
}

extension OpenAI.Path.Organization.Project.Health.Alert {
    public func get() async throws(OpenAI.Failure) -> OpenAI.HealthAlertResource { try await self.contract.organization.projects.health.alerts.get(projectId: self.projectId, alertId: self.alertId) }
}
