import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.FineTuning.FineTuningJob {
    public struct Checkpoints: Sendable {
        package let contract: OpenAIContracts.API
        package let fineTuningJobId: String
    }
}

extension OpenAI.Path.FineTuning.FineTuningJob {
    public var checkpoints: OpenAI.Path.FineTuning.FineTuningJob.Checkpoints { .init(contract: contract, fineTuningJobId: fineTuningJobId) }
}

extension OpenAI.Path.FineTuning.FineTuningJob.Checkpoints {
    public func list(after: String? = nil, limit: Int64? = nil) async throws(OpenAI.Failure) -> OpenAI.ListFineTuningJobCheckpointsResponse {
        try await self.contract.fineTuning.jobs.checkpoints.list(fineTuningJobId: self.fineTuningJobId, OpenAIContracts3.FineTuning.Jobs.Checkpoints.Request.ListQuery(after: after, limit: limit))
    }
}
