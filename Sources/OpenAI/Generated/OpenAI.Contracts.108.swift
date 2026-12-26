public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_2
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI.Path.Organization.Project {
    public struct SpendAlerts: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var spendAlerts: OpenAI.Path.Organization.Project.SpendAlerts { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.SpendAlerts {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts1.Organization.Projects.SpendAlerts.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlertListResource {
        try await self.contract.organization.projects.spendAlerts.list(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.SpendAlerts.Request.ListQuery(limit: limit, order: order, after: after, before: before)
        )
    }

    public func create(thresholdAmount: Int64, notificationChannel: OpenAI.SpendAlertNotificationChannel) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlert {
        try await self.contract.organization.projects.spendAlerts.create(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.SpendAlerts.Request.Create(thresholdAmount: thresholdAmount, notificationChannel: notificationChannel)
        )
    }
}
