import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Organization {
    public struct SpendLimit: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var spendLimit: OpenAI.Path.Organization.SpendLimit { .init(contract: contract) }
}

extension OpenAI.Path.Organization.SpendLimit {
    public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendLimitResource { try await self.contract.organization.spendLimit.get() }

    public func update(thresholdAmount: Int64, notificationChannel: OpenAI.SpendLimitEmailNotificationChannelParams? = nil) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendLimitResource {
        try await self.contract.organization.spendLimit.update(OpenAIContracts2.Organization.SpendLimit.Request.Update(thresholdAmount: thresholdAmount, notificationChannel: notificationChannel))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendLimitDeletedResource { try await self.contract.organization.spendLimit.delete() }
}
