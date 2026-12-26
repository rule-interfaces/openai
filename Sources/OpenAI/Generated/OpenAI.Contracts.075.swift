import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization {
    public struct TextWatermarking: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var textWatermarking: OpenAI.Path.Organization.TextWatermarking { .init(contract: contract) }
}

extension OpenAI.Path.Organization.TextWatermarking {
    public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationTextWatermarkingResource { try await self.contract.organization.textWatermarking.get() }

    public func update(enabledModelIds: [String]? = nil) async throws(OpenAI.Failure) -> OpenAI.OrganizationTextWatermarkingResource {
        try await self.contract.organization.textWatermarking.update(OpenAIContracts2.Organization.TextWatermarking.Request.Update(enabledModelIds: enabledModelIds))
    }
}
