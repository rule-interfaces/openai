public import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path.Organization.Health {
    public struct AlertRules: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization.Health {
    public var alertRules: OpenAI.Path.Organization.Health.AlertRules { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Health.AlertRules {
    public func get(
        type: OpenAIContracts2.Organization.Health.AlertRules.Request.GetQueryQuery.TypeValue? = nil,
        enabled: Bool? = nil,
        limit: Int64? = nil,
        page: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRulePageResource {
        try await self.contract.organization.health.alertRules.get(OpenAIContracts2.Organization.Health.AlertRules.Request.GetQueryQuery(type: type, enabled: enabled, limit: limit, page: page))
    }

    public func create(
        name: String,
        condition: OpenAIContracts2.Organization.Health.AlertRules.Request.Create.Condition,
        enabled: Bool? = nil,
        filters: OpenAI.AlertRuleFiltersParams? = nil,
        notifications: OpenAI.AlertRuleNotificationsParams? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource {
        try await self.contract.organization.health.alertRules.create(
            OpenAIContracts2.Organization.Health.AlertRules.Request.Create(name: name, condition: condition, enabled: enabled, filters: filters, notifications: notifications)
        )
    }
}
