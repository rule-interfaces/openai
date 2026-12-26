public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.FineTuning.FineTunedModelCheckpoint {
    public struct Permissions: Sendable {
        package let contract: OpenAIContracts.API
        package let fineTunedModelCheckpoint: String
    }
}

extension OpenAI.Path.FineTuning.FineTunedModelCheckpoint {
    public var permissions: OpenAI.Path.FineTuning.FineTunedModelCheckpoint.Permissions { .init(contract: contract, fineTunedModelCheckpoint: fineTunedModelCheckpoint) }
}

extension OpenAI.Path.FineTuning.FineTunedModelCheckpoint.Permissions {
    public func list(
        projectId: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: OpenAIContracts3.FineTuning.Checkpoints.Permissions.Request.ListQuery.Order? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ListFineTuningCheckpointPermissionResponse {
        try await self.contract.fineTuning.checkpoints.permissions.list(
            fineTunedModelCheckpoint: self.fineTunedModelCheckpoint,
            OpenAIContracts3.FineTuning.Checkpoints.Permissions.Request.ListQuery(projectId: projectId, after: after, limit: limit, order: order)
        )
    }

    public func create(projectIds: [String]) async throws(OpenAI.Failure) -> OpenAI.ListFineTuningCheckpointPermissionResponse {
        try await self.contract.fineTuning.checkpoints.permissions.create(
            fineTunedModelCheckpoint: self.fineTunedModelCheckpoint,
            OpenAIContracts3.FineTuning.Checkpoints.Permissions.Request.Create(projectIds: projectIds)
        )
    }
}
