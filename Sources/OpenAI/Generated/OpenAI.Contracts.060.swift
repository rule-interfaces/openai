public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI.Path.Organization {
    public struct SpendAlerts: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var spendAlerts: OpenAI.Path.Organization.SpendAlerts { .init(contract: contract) }
}

extension OpenAI.Path.Organization.SpendAlerts {
    public func list(
        limit: Int64? = nil,
        order: OpenAIContracts1.Organization.SpendAlerts.Request.ListQuery.Order? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlertListResource {
        try await self.contract.organization.spendAlerts.list(OpenAIContracts1.Organization.SpendAlerts.Request.ListQuery(limit: limit, order: order, after: after, before: before))
    }

    public func create(thresholdAmount: Int64, notificationChannel: OpenAI.SpendAlertNotificationChannel) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlert {
        try await self.contract.organization.spendAlerts.create(OpenAIContracts1.Organization.SpendAlerts.Request.Create(thresholdAmount: thresholdAmount, notificationChannel: notificationChannel))
    }
}
