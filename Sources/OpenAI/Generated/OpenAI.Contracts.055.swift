public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization {
    public struct DataRetention: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var dataRetention: OpenAI.Path.Organization.DataRetention { .init(contract: contract) }
}

extension OpenAI.Path.Organization.DataRetention {
    public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationDataRetention { try await self.contract.organization.dataRetention.get() }

    public func update(retentionType: OpenAIContracts1.Organization.DataRetention.Request.Update.RetentionType) async throws(OpenAI.Failure) -> OpenAI.OrganizationDataRetention {
        try await self.contract.organization.dataRetention.update(OpenAIContracts1.Organization.DataRetention.Request.Update(retentionType: retentionType))
    }
}
