public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Organization {
    public struct Key: Sendable {
        package let contract: OpenAIContracts.API
        package let keyId: String
    }
}

extension OpenAI.Path.Organization {
    public func key(_ keyId: String) -> OpenAI.Path.Organization.Key { .init(contract: contract, keyId: keyId) }
}

extension OpenAI.Path.Organization.Key {
    public func get() async throws(OpenAI.Failure) -> OpenAI.AdminApiKey { try await self.contract.organization.adminApiKeys.get(keyId: self.keyId) }

    public func delete() async throws(OpenAI.Failure) -> OpenAIContracts1.Organization.AdminApiKeys.Reply.Delete { try await self.contract.organization.adminApiKeys.delete(keyId: self.keyId) }
}
