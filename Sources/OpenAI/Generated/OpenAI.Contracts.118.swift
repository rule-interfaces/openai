public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Organization.Project.Health {
    public struct AlertRule: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
        package let alertRuleId: String
    }
}

extension OpenAI.Path.Organization.Project.Health {
    public func alertRule(_ alertRuleId: String) -> OpenAI.Path.Organization.Project.Health.AlertRule { .init(contract: contract, projectId: projectId, alertRuleId: alertRuleId) }
}

extension OpenAI.Path.Organization.Project.Health.AlertRule {
    public func get() async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource {
        try await self.contract.organization.projects.health.alertRules.get(projectId: self.projectId, alertRuleId: self.alertRuleId)
    }

    public func update(
        expectedVersion: Int64,
        name: String? = nil,
        enabled: Bool? = nil,
        condition: OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Update.Condition? = nil,
        filters: OpenAI.AlertRuleFiltersParams? = nil,
        notifications: OpenAI.UpdateAlertRuleNotificationsParams? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource {
        try await self.contract.organization.projects.health.alertRules.update(
            projectId: self.projectId,
            alertRuleId: self.alertRuleId,
            OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Update(
                expectedVersion: expectedVersion,
                name: name,
                enabled: enabled,
                condition: condition,
                filters: filters,
                notifications: notifications
            )
        )
    }

    public func delete(expectedVersion: Int64) async throws(OpenAI.Failure) -> OpenAI.DeletedHealthAlertRuleResource {
        try await self.contract.organization.projects.health.alertRules.delete(
            projectId: self.projectId,
            alertRuleId: self.alertRuleId,
            OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.DeleteQuery(expectedVersion: expectedVersion)
        )
    }
}
