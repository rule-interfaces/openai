import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Organization.Health {
    public struct Alert: Sendable {
        package let contract: OpenAIContracts.API
        package let alertId: String
    }
}

extension OpenAI.Path.Organization.Health {
    public func alert(_ alertId: String) -> OpenAI.Path.Organization.Health.Alert { .init(contract: contract, alertId: alertId) }
}

extension OpenAI.Path.Organization.Health.Alert {
    public func get() async throws(OpenAI.Failure) -> OpenAI.HealthAlertResource { try await self.contract.organization.health.alerts.get(alertId: self.alertId) }
}
