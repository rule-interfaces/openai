import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Organization {
    public struct ExternalStorageStep: Sendable {
        package let contract: OpenAIContracts.API
        package let externalStorageId: String
    }
}

extension OpenAI.Path.Organization {
    public func externalStorage(_ externalStorageId: String) -> OpenAI.Path.Organization.ExternalStorageStep { .init(contract: contract, externalStorageId: externalStorageId) }
}

extension OpenAI.Path.Organization.ExternalStorageStep {
    public func get() async throws(OpenAI.Failure) -> OpenAI.ExternalStorageResponse { try await self.contract.organization.externalStorage.get(externalStorageId: self.externalStorageId) }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.ExternalStorageDeletedResource {
        try await self.contract.organization.externalStorage.delete(externalStorageId: self.externalStorageId)
    }

    public func validate() async throws(OpenAI.Failure) -> OpenAI.ExternalStorageResponse { try await self.contract.organization.externalStorage.validate(externalStorageId: self.externalStorageId) }
}
