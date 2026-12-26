import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI.Path.Organization {
    public struct Alert: Sendable {
        package let contract: OpenAIContracts.API
        package let alertId: String
    }
}

extension OpenAI.Path.Organization {
    public func alert(_ alertId: String) -> OpenAI.Path.Organization.Alert { .init(contract: contract, alertId: alertId) }
}

extension OpenAI.Path.Organization.Alert {
    public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlert { try await self.contract.organization.spendAlerts.get(alertId: self.alertId) }

    public func update(thresholdAmount: Int64, notificationChannel: OpenAI.SpendAlertNotificationChannel) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlert {
        try await self.contract.organization.spendAlerts.update(
            alertId: self.alertId,
            OpenAIContracts1.Organization.SpendAlerts.Request.Update(thresholdAmount: thresholdAmount, notificationChannel: notificationChannel)
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlertDeletedResource { try await self.contract.organization.spendAlerts.delete(alertId: self.alertId) }
}
