public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path.Organization.Project.Health {
    public struct AlertRules: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project.Health {
    public var alertRules: OpenAI.Path.Organization.Project.Health.AlertRules { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.Health.AlertRules {
    public func get(
        type: OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.GetProjectIdQueryQuery.TypeValue? = nil,
        enabled: Bool? = nil,
        limit: Int64? = nil,
        page: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRulePageResource {
        try await self.contract.organization.projects.health.alertRules.get(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.GetProjectIdQueryQuery(type: type, enabled: enabled, limit: limit, page: page)
        )
    }

    public func create(
        name: String,
        condition: OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Create.Condition,
        enabled: Bool? = nil,
        filters: OpenAI.AlertRuleFiltersParams? = nil,
        notifications: OpenAI.AlertRuleNotificationsParams? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource {
        try await self.contract.organization.projects.health.alertRules.create(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.Health.AlertRules.Request.Create(name: name, condition: condition, enabled: enabled, filters: filters, notifications: notifications)
        )
    }
}
