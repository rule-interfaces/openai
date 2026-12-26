public import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Organization.Health {
    public struct AlertRule: Sendable {
        package let contract: OpenAIContracts.API
        package let alertRuleId: String
    }
}

extension OpenAI.Path.Organization.Health {
    public func alertRule(_ alertRuleId: String) -> OpenAI.Path.Organization.Health.AlertRule { .init(contract: contract, alertRuleId: alertRuleId) }
}

extension OpenAI.Path.Organization.Health.AlertRule {
    public func get() async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource { try await self.contract.organization.health.alertRules.get(alertRuleId: self.alertRuleId) }

    public func update(
        expectedVersion: Int64,
        name: String? = nil,
        enabled: Bool? = nil,
        condition: OpenAIContracts2.Organization.Health.AlertRules.Request.Update.Condition? = nil,
        filters: OpenAI.AlertRuleFiltersParams? = nil,
        notifications: OpenAI.UpdateAlertRuleNotificationsParams? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource {
        try await self.contract.organization.health.alertRules.update(
            alertRuleId: self.alertRuleId,
            OpenAIContracts2.Organization.Health.AlertRules.Request.Update(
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
        try await self.contract.organization.health.alertRules.delete(
            alertRuleId: self.alertRuleId,
            OpenAIContracts2.Organization.Health.AlertRules.Request.DeleteQuery(expectedVersion: expectedVersion)
        )
    }
}
