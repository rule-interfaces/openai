import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Organization {
    public struct ExternalKey: Sendable {
        package let contract: OpenAIContracts.API
        package let externalKeyId: String
    }
}

extension OpenAI.Path.Organization {
    public func externalKey(_ externalKeyId: String) -> OpenAI.Path.Organization.ExternalKey { .init(contract: contract, externalKeyId: externalKeyId) }
}

extension OpenAI.Path.Organization.ExternalKey {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ExternalKeyResource { try await self.contract.organization.externalKeys.get(externalKeyId: self.externalKeyId) }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.ExternalKeyResource { try await self.contract.organization.externalKeys.delete(externalKeyId: self.externalKeyId) }

    public func validate() async throws(OpenAI.Failure) -> OpenAI.ValidateExternalKeyResource { try await self.contract.organization.externalKeys.validate(externalKeyId: self.externalKeyId) }
}
