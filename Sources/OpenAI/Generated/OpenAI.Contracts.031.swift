public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.FineTuning {
    public struct Jobs: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.FineTuning {
    public var jobs: OpenAI.Path.FineTuning.Jobs { .init(contract: contract) }
}

extension OpenAI.Path.FineTuning.Jobs {
    public func list(after: String? = nil, limit: Int64? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.ListPaginatedFineTuningJobsResponse {
        try await self.contract.fineTuning.jobs.list(OpenAIContracts3.FineTuning.Jobs.Request.ListQuery(after: after, limit: limit, metadata: metadata))
    }

    public func create(
        model: OpenAIContracts3.FineTuning.Jobs.Request.Create.Model,
        trainingFile: String,
        hyperparameters: OpenAIContracts3.FineTuning.Jobs.Request.Create.Hyperparameters? = nil,
        suffix: String? = nil,
        validationFile: String? = nil,
        integrations: [OpenAIContracts3.FineTuning.Jobs.Request.Create.Integrations]? = nil,
        seed: Int64? = nil,
        method: OpenAI.FineTuneMethod? = nil,
        metadata: [String: String]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.FineTuningJob {
        try await self.contract.fineTuning.jobs.create(
            OpenAIContracts3.FineTuning.Jobs.Request.Create(
                model: model,
                trainingFile: trainingFile,
                hyperparameters: hyperparameters,
                suffix: suffix,
                validationFile: validationFile,
                integrations: integrations,
                seed: seed,
                method: method,
                metadata: metadata
            )
        )
    }
}
