import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.FineTuning.FineTunedModelCheckpoint {
    public struct Permission: Sendable {
        package let contract: OpenAIContracts.API
        package let fineTunedModelCheckpoint: String
        package let permissionId: String
    }
}

extension OpenAI.Path.FineTuning.FineTunedModelCheckpoint {
    public func permission(_ permissionId: String) -> OpenAI.Path.FineTuning.FineTunedModelCheckpoint.Permission {
        .init(contract: contract, fineTunedModelCheckpoint: fineTunedModelCheckpoint, permissionId: permissionId)
    }
}

extension OpenAI.Path.FineTuning.FineTunedModelCheckpoint.Permission {
    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteFineTuningCheckpointPermissionResponse {
        try await self.contract.fineTuning.checkpoints.permissions.delete(fineTunedModelCheckpoint: self.fineTunedModelCheckpoint, permissionId: self.permissionId)
    }
}
